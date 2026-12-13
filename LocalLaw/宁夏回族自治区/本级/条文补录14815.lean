import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第四条（节选）　县级以上人民政府交通主管部门利用贷款或者向企业、个人有偿集资建设的公路（以下简称政府还贷公路），国内外经济组织投资建设或者依照公路法的规定受让政府还贷公路收费权的公路（以下简称经营性公路），经依法批准后，方可收取车辆通行费。
事前手续条件分支
-/
def check_7c328f5835db_4 : Rule := ⟨"县级以上人民政府交通主管部门利用贷款或者向企业、个人有偿集资建设的公路（以下简称政府还贷公路），国内外经济组织投资建设或者依照公路法的规定受让政府还贷公路收费权的公路（以下简称经营性公路），", .prerequisite, "依法批准", .approval, "收取车辆通行费"⟩
theorem rule_7c328f5835db_4 (e : Evidence) :
    review check_7c328f5835db_4 e = .satisfied ↔ completed check_7c328f5835db_4 e :=
  completed_iff check_7c328f5835db_4 e
example : tests check_7c328f5835db_4 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
