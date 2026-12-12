import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十六条（节选）　符合下列条件之一的本村村民，可以申请建房：（一）无自有农村住房的；（二）具备分户条件，确需另立新户修建住房的；（三）现有住房属于危旧房需要拆除重建的；（四）原有住房因灾毁损需要重建的；（五）因国家、集体建设需要迁建或者按政策实行移民搬迁的；（六）法律法规规定的其他情形。
列举条件择一核对
-/
def check_d61771679628_16 : Rule := ⟨"符合", "下列条件之一的本村村民，可以申请建房",
    "无自有农村住房的", "具备分户条件，确需另立新户修建住房的", ["现有住房属于危旧房需要拆除重建的", "原有住房因灾毁损需要重建的", "因国家、集体建设需要迁建或者按政策实行移民搬迁的", "法律法规规定的其他情形"], some "法律法规规定的其他情形"⟩
theorem rule_d61771679628_16 (e : Evidence) :
    review check_d61771679628_16 e = .triggered ↔ hit check_d61771679628_16 e :=
  hit_iff check_d61771679628_16 e
example : tests check_d61771679628_16 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
