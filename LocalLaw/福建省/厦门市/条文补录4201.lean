import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十六条（节选）　农业行政主管部门及其农村审计机构的工作人员有下列行为之一的，由上级主管部门或其所在单位给予行政处分；构成犯罪的，依法追究其刑事责任：（一）利用职权，谋取私利的；（二）弄虚作假，徇私舞弊的；（三）玩忽职守，给被审计单位和个人造成损失的；（四）泄露审计工作秘密的；（五）在审计工作中有其他违法违纪行为的。
列举行为择一核对
-/
def check_3e68379f5f17_26 : Rule := ⟨"农业行政主管部门及其农村审计机构的工作人员有", "下列行为之一的，由上级主管部门或其所在单位给予行政处分；构成犯罪的，依法追究其刑事责任",
    "利用职权，谋取私利的", "弄虚作假，徇私舞弊的", ["玩忽职守，给被审计单位和个人造成损失的", "泄露审计工作秘密的", "在审计工作中有其他违法违纪行为的"], none⟩
theorem rule_3e68379f5f17_26 (e : Evidence) :
    review check_3e68379f5f17_26 e = .triggered ↔ hit check_3e68379f5f17_26 e :=
  hit_iff check_3e68379f5f17_26 e
example : tests check_3e68379f5f17_26 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
