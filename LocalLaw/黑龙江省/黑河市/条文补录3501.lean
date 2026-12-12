import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第十三条（节选）　建筑物进行门窗改建、外立面装修、搭建阳台或者封闭阳台、平台和外走廊等工程建设，应当经城乡规划主管部门批准。
必经手续要求
-/
def check_0667f4dd3dec_13 : Rule := ⟨"建筑物进行门窗改建、外立面装修、搭建阳台或者封闭阳台、平台和外走廊等工程建设，", .duty, "城乡规划主管部门批准", .approval, ""⟩
theorem rule_0667f4dd3dec_13 (e : Evidence) :
    review check_0667f4dd3dec_13 e = .satisfied ↔ completed check_0667f4dd3dec_13 e :=
  completed_iff check_0667f4dd3dec_13 e
example : tests check_0667f4dd3dec_13 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第三十一条（节选）　因举办文化、体育、旅游、公益活动或者各类展销、商业宣传等活动，需要临时设置户外广告设施的，应当经市容环境卫生主管部门同意。
必经手续要求
-/
def check_0667f4dd3dec_31 : Rule := ⟨"因举办文化、体育、旅游、公益活动或者各类展销、商业宣传等活动，需要临时设置户外广告设施的，", .duty, "市容环境卫生主管部门同意", .consent, ""⟩
theorem rule_0667f4dd3dec_31 (e : Evidence) :
    review check_0667f4dd3dec_31 e = .satisfied ↔ completed check_0667f4dd3dec_31 e :=
  completed_iff check_0667f4dd3dec_31 e
example : tests check_0667f4dd3dec_31 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .satisfied, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
