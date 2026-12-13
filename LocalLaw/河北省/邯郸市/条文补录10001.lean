import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第四十四条（节选）　热源单位与供热单位、两个供热单位之间用于热费结算的供热计量装置，其购置、安装及维修更换费用双方应当在合同中约定。
义务限定核对·时间地点或场合
-/
def check_f0c5a083d1f8_44 : Rule :=
  ⟨"热源单位与供热单位、两个供热单位之间用于热费结算的供热计量装置，其购置、安装及维修更换费用双方应当", .occasion, "在合同中约定"⟩
theorem rule_f0c5a083d1f8_44 (e : Evidence) :
    (review check_f0c5a083d1f8_44 e = .matched ↔
      e.scope check_f0c5a083d1f8_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0c5a083d1f8_44.conduct = .yes ∧ e.qualification check_f0c5a083d1f8_44.aspect check_f0c5a083d1f8_44.conduct = .yes) ∧
    (review check_f0c5a083d1f8_44 e = .wrongQualification ↔
      e.scope check_f0c5a083d1f8_44.context = .yes ∧ e.linked = .yes ∧
      e.action check_f0c5a083d1f8_44.conduct = .yes ∧ e.qualification check_f0c5a083d1f8_44.aspect check_f0c5a083d1f8_44.conduct = .no) :=
  outcomes check_f0c5a083d1f8_44 e
example : tests check_f0c5a083d1f8_44 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第六条（节选）　每年3月5日为志愿者日,有关单位、新闻媒体等应当在当周集中开展和宣传志愿服务活动。
义务限定核对·时间地点或场合
-/
def check_b4b6f1ff7d0c_6 : Rule :=
  ⟨"每年3月5日为志愿者日,有关单位、新闻媒体等应当", .occasion, "在当周集中开展和宣传志愿服务活动"⟩
theorem rule_b4b6f1ff7d0c_6 (e : Evidence) :
    (review check_b4b6f1ff7d0c_6 e = .matched ↔
      e.scope check_b4b6f1ff7d0c_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_b4b6f1ff7d0c_6.conduct = .yes ∧ e.qualification check_b4b6f1ff7d0c_6.aspect check_b4b6f1ff7d0c_6.conduct = .yes) ∧
    (review check_b4b6f1ff7d0c_6 e = .wrongQualification ↔
      e.scope check_b4b6f1ff7d0c_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_b4b6f1ff7d0c_6.conduct = .yes ∧ e.qualification check_b4b6f1ff7d0c_6.aspect check_b4b6f1ff7d0c_6.conduct = .no) :=
  outcomes check_b4b6f1ff7d0c_6 e
example : tests check_b4b6f1ff7d0c_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
