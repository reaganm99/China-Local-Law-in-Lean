import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十五条（节选）　管廊建设工程竣工后，建设单位应当按照规定及时组织竣工验收，竣工验收合格后方可交付使用。
事项发生阶段核对
-/
def check_34e5a026d9a4_15 : Rule :=
  ⟨"管廊建设工程竣工", .after, "建设单位", .duty, "按照规定及时组织竣工验收，竣工验收合格后方可交付使用"⟩
theorem rule_34e5a026d9a4_15 (e : Evidence) :
    (review check_34e5a026d9a4_15 e = .missing ∨ review check_34e5a026d9a4_15 e = .prohibited) ↔
    conflict check_34e5a026d9a4_15 e := conflict_iff check_34e5a026d9a4_15 e
example : tests check_34e5a026d9a4_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四十八条（节选）　逾期未改正的，可以拆除。
条件与规范方向核对
-/
def check_4c38efe96492_48 : Rule :=
  ⟨"逾期未改正", .condition, "", .option, "拆除"⟩
theorem rule_4c38efe96492_48 (e : Evidence) :
    (review check_4c38efe96492_48 e = .missing ∨ review check_4c38efe96492_48 e = .prohibited) ↔
    conflict check_4c38efe96492_48 e := conflict_iff check_4c38efe96492_48 e
example : tests check_4c38efe96492_48 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第二十条（节选）　利用公共场地及其空间设置的户外商业、公益广告设施设置权期满后，仍符合设置规范的，设置权应当重新招标、拍卖。
条件与规范方向核对
-/
def check_b8a3b682fcd5_20 : Rule :=
  ⟨"利用公共场地及其空间设置的户外商业、公益广告设施设置权期满后，仍符合设置规范", .condition, "设置权", .duty, "重新招标、拍卖"⟩
theorem rule_b8a3b682fcd5_20 (e : Evidence) :
    (review check_b8a3b682fcd5_20 e = .missing ∨ review check_b8a3b682fcd5_20 e = .prohibited) ↔
    conflict check_b8a3b682fcd5_20 e := conflict_iff check_b8a3b682fcd5_20 e
example : tests check_b8a3b682fcd5_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第十八条（节选）　既有建设项目日可回收污（废）水水量在七十五立方米以上，日再生水需水量在五十立方米以上，且具备建设场地等条件的，产权单位应当按照再生水需求量建设分散式再生水利用设施。
条件与规范方向核对
-/
def check_6ecc7719b904_18 : Rule :=
  ⟨"既有建设项目日可回收污（废）水水量在七十五立方米以上，日再生水需水量在五十立方米以上，且具备建设场地等条件", .condition, "产权单位", .duty, "按照再生水需求量建设分散式再生水利用设施"⟩
theorem rule_6ecc7719b904_18 (e : Evidence) :
    (review check_6ecc7719b904_18 e = .missing ∨ review check_6ecc7719b904_18 e = .prohibited) ↔
    conflict check_6ecc7719b904_18 e := conflict_iff check_6ecc7719b904_18 e
example : tests check_6ecc7719b904_18 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
