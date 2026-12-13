<style>
#instances .xray-service-bar, #instances .xray-status-group, #instances .xray-service-actions,
#instances .xray-row-actions { display:flex; align-items:center; flex-wrap:wrap; gap:6px; }
#instances .xray-service-bar { width:100%; box-sizing:border-box; padding:12px 8px; }
#instances .xray-row-actions { justify-content:flex-end; gap:3px; white-space:normal; }
#instances .xray-service-actions { margin-left:auto; justify-content:flex-end; }
#instances .xray-status-group .label, #instances .xray-service-actions .btn {
    height:32px; box-sizing:border-box; display:inline-flex; align-items:center; justify-content:center;
}
#instances .xray-status-group .label { padding:0 10px; font-size:12px; }
#instances .xray-service-actions .btn-group { flex:none; }
#instances #testConnectResult:empty { display:none; }
</style>
<div id="instances">

    {# ── Service toolbar ─────────────────────────────────────────────── #}
    <div class="row">
        <section class="col-xs-12">
            <div class="xray-service-bar">

                {# Status badges #}
                <div class="xray-status-group">
                    <span id="badge_xray" class="label label-default">proxy: ...</span>
                    <span id="badge_tun"  class="label label-default">hev-socks5-tunnel: ...</span>
                </div>

                

                {# Global service controls #}
                <div class="xray-service-actions">
                <div class="btn-group">
                    <button id="btnStartAll" class="btn btn-sm btn-success"
                            title="{{ xlang._('Start the tunnel') }}">
                        <i class="fa fa-play fa-fw"></i> {{ xlang._('Start') }}
                    </button>
                    <button id="btnStopAll" class="btn btn-sm btn-danger"
                            title="{{ xlang._('Stop the tunnel') }}">
                        <i class="fa fa-stop fa-fw"></i> {{ xlang._('Stop') }}
                    </button>
                    <button id="btnRestartAll" class="btn btn-sm btn-warning"
                            title="{{ xlang._('Restart the tunnel') }}">
                        <i class="fa fa-refresh fa-fw"></i> {{ xlang._('Restart') }}
                    </button>
                </div>

                

                </div>

            </div>
        </section>
    </div>

    <table id="tunnelGrid" class="table table-condensed table-hover table-striped">
        <thead><tr>
            <th>{{ xlang._('Tunnel') }}</th>
            <th>{{ xlang._('Interface') }}</th>
            <th>{{ xlang._('SOCKS') }}</th>
            <th>{{ xlang._('Endpoints') }}</th>
            <th>{{ xlang._('Status') }}</th>
            <th></th>
        </tr></thead>
        <tbody id="tunnelRows"></tbody>
    </table>
    <div class="btn-toolbar" style="padding:0 8px 12px">
        <button type="button" id="btnAddTunnel" class="btn btn-sm btn-primary"><i class="fa fa-plus"></i> {{ xlang._('Add tunnel') }}</button>
    </div>
</div>
