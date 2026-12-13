import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《广西壮族自治区河道管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1445ddd602e
原文节选
第二十二条（节选）　在河道管理范围内修筑临时围堰等工程设施，须经河道主管机关审查同意，
必经手续要求
-/
def check_43bbf5a33ccd_22 : Rule := ⟨"在河道管理范围内修筑临时围堰等工程设施，", .duty, "河道主管机关审查同意", .examinationConsent, ""⟩
theorem rule_43bbf5a33ccd_22 (e : Evidence) :
    review check_43bbf5a33ccd_22 e = .satisfied ↔ completed check_43bbf5a33ccd_22 e :=
  completed_iff check_43bbf5a33ccd_22 e
example : tests check_43bbf5a33ccd_22 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb140b6be5f84
原文节选
第二十四条（节选）　采砂机具在禁采期应当按照所在地县级人民政府指定的地点停放，未经同意不得擅自离开。
未办手续禁止分支
-/
def check_ef0837f3a3ad_24 : Rule := ⟨"采砂机具在禁采期应当按照所在地县级人民政府指定的地点停放，", .prohibition, "同意", .consent, "擅自离开"⟩
theorem rule_ef0837f3a3ad_24 (e : Evidence) :
    review check_ef0837f3a3ad_24 e = .satisfied ↔ completed check_ef0837f3a3ad_24 e :=
  completed_iff check_ef0837f3a3ad_24 e
example : tests check_ef0837f3a3ad_24 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
