import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第二十五条（节选）　博物馆应当根据服务时间、馆舍规模、藏品数量、参观人数等因素配备工作人员。
义务限定核对·依据或标准
-/
def check_d61fdf7a08d0_25 : Rule :=
  ⟨"博物馆应当", .basis, "根据服务时间、馆舍规模、藏品数量、参观人数等因素配备工作人员"⟩
theorem rule_d61fdf7a08d0_25 (e : Evidence) :
    (review check_d61fdf7a08d0_25 e = .matched ↔
      e.scope check_d61fdf7a08d0_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_d61fdf7a08d0_25.conduct = .yes ∧ e.qualification check_d61fdf7a08d0_25.aspect check_d61fdf7a08d0_25.conduct = .yes) ∧
    (review check_d61fdf7a08d0_25 e = .wrongQualification ↔
      e.scope check_d61fdf7a08d0_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_d61fdf7a08d0_25.conduct = .yes ∧ e.qualification check_d61fdf7a08d0_25.aspect check_d61fdf7a08d0_25.conduct = .no) :=
  outcomes check_d61fdf7a08d0_25 e
example : tests check_d61fdf7a08d0_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第三十三条（节选）　新建城市道路，地上线缆应当按照规划设计同步入地。
义务限定核对·依据或标准
-/
def check_95e8e9156565_33 : Rule :=
  ⟨"新建城市道路，地上线缆应当", .basis, "按照规划设计同步入地"⟩
theorem rule_95e8e9156565_33 (e : Evidence) :
    (review check_95e8e9156565_33 e = .matched ↔
      e.scope check_95e8e9156565_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_95e8e9156565_33.conduct = .yes ∧ e.qualification check_95e8e9156565_33.aspect check_95e8e9156565_33.conduct = .yes) ∧
    (review check_95e8e9156565_33 e = .wrongQualification ↔
      e.scope check_95e8e9156565_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_95e8e9156565_33.conduct = .yes ∧ e.qualification check_95e8e9156565_33.aspect check_95e8e9156565_33.conduct = .no) :=
  outcomes check_95e8e9156565_33 e
example : tests check_95e8e9156565_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第二十七条（节选）　科技三项费应当用于应用技术研究、农业科技研究、社会公益研究、高新技术研究、新产品开发、重大科技攻关、软科学研究、人才培养及科技成果转化等方面。
义务限定核对·用途限定
-/
def check_7aa0757f96b2_27 : Rule :=
  ⟨"科技三项费应当", .purpose, "用于应用技术研究、农业科技研究、社会公益研究、高新技术研究、新产品开发、重大科技攻关、软科学研究、人才培养及科技成果转化等方面"⟩
theorem rule_7aa0757f96b2_27 (e : Evidence) :
    (review check_7aa0757f96b2_27 e = .matched ↔
      e.scope check_7aa0757f96b2_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_7aa0757f96b2_27.conduct = .yes ∧ e.qualification check_7aa0757f96b2_27.aspect check_7aa0757f96b2_27.conduct = .yes) ∧
    (review check_7aa0757f96b2_27 e = .wrongQualification ↔
      e.scope check_7aa0757f96b2_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_7aa0757f96b2_27.conduct = .yes ∧ e.qualification check_7aa0757f96b2_27.aspect check_7aa0757f96b2_27.conduct = .no) :=
  outcomes check_7aa0757f96b2_27 e
example : tests check_7aa0757f96b2_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第四条（节选）　科技风险投资应当坚持政府引导，市场运作，专家参与，多渠道、多元化发展的原则。
义务限定核对·原则要求
-/
def check_4bca7d91571b_4 : Rule :=
  ⟨"科技风险投资应当", .principle, "坚持政府引导，市场运作，专家参与，多渠道、多元化发展的原则"⟩
theorem rule_4bca7d91571b_4 (e : Evidence) :
    (review check_4bca7d91571b_4 e = .matched ↔
      e.scope check_4bca7d91571b_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bca7d91571b_4.conduct = .yes ∧ e.qualification check_4bca7d91571b_4.aspect check_4bca7d91571b_4.conduct = .yes) ∧
    (review check_4bca7d91571b_4 e = .wrongQualification ↔
      e.scope check_4bca7d91571b_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_4bca7d91571b_4.conduct = .yes ∧ e.qualification check_4bca7d91571b_4.aspect check_4bca7d91571b_4.conduct = .no) :=
  outcomes check_4bca7d91571b_4 e
example : tests check_4bca7d91571b_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
