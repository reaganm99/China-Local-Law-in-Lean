import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第二十二条（节选）　已建成的露天停车场应当按照绿化标准逐步改建。
义务限定核对·依据或标准
-/
def check_c638dae2c9b7_22 : Rule :=
  ⟨"已建成的露天停车场应当", .basis, "按照绿化标准逐步改建"⟩
theorem rule_c638dae2c9b7_22 (e : Evidence) :
    (review check_c638dae2c9b7_22 e = .matched ↔
      e.scope check_c638dae2c9b7_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_c638dae2c9b7_22.conduct = .yes ∧ e.qualification check_c638dae2c9b7_22.aspect check_c638dae2c9b7_22.conduct = .yes) ∧
    (review check_c638dae2c9b7_22 e = .wrongQualification ↔
      e.scope check_c638dae2c9b7_22.context = .yes ∧ e.linked = .yes ∧
      e.action check_c638dae2c9b7_22.conduct = .yes ∧ e.qualification check_c638dae2c9b7_22.aspect check_c638dae2c9b7_22.conduct = .no) :=
  outcomes check_c638dae2c9b7_22 e
example : tests check_c638dae2c9b7_22 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第十条（节选）　当地地表水和入境水应当按照确定的用水总量和指标使用，解决生产生活、农业灌溉、生态用水等用水需求。
义务限定核对·依据或标准
-/
def check_15da487a9699_10 : Rule :=
  ⟨"当地地表水和入境水应当", .basis, "按照确定的用水总量和指标使用，解决生产生活、农业灌溉、生态用水等用水需求"⟩
theorem rule_15da487a9699_10 (e : Evidence) :
    (review check_15da487a9699_10 e = .matched ↔
      e.scope check_15da487a9699_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_15da487a9699_10.conduct = .yes ∧ e.qualification check_15da487a9699_10.aspect check_15da487a9699_10.conduct = .yes) ∧
    (review check_15da487a9699_10 e = .wrongQualification ↔
      e.scope check_15da487a9699_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_15da487a9699_10.conduct = .yes ∧ e.qualification check_15da487a9699_10.aspect check_15da487a9699_10.conduct = .no) :=
  outcomes check_15da487a9699_10 e
example : tests check_15da487a9699_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第十五条（节选）　管委会应当依据省人民政府编制的农高区建设发展规划和市人民政府编制的农高区总体发展规划等，聚焦主导产业集聚发展，科学布局现代农业种植区、科研试验区、农产品精深加工区等功能板块，推动一二三产业融合发展和产城融合。
义务限定核对·依据或标准
-/
def check_35dabc10bc83_15 : Rule :=
  ⟨"管委会应当", .basis, "依据省人民政府编制的农高区建设发展规划和市人民政府编制的农高区总体发展规划等，聚焦主导产业集聚发展，科学布局现代农业种植区、科研试验区、农产品精深加工区等功能板块，推动一二三产业融合发展和产城融合"⟩
theorem rule_35dabc10bc83_15 (e : Evidence) :
    (review check_35dabc10bc83_15 e = .matched ↔
      e.scope check_35dabc10bc83_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_35dabc10bc83_15.conduct = .yes ∧ e.qualification check_35dabc10bc83_15.aspect check_35dabc10bc83_15.conduct = .yes) ∧
    (review check_35dabc10bc83_15 e = .wrongQualification ↔
      e.scope check_35dabc10bc83_15.context = .yes ∧ e.linked = .yes ∧
      e.action check_35dabc10bc83_15.conduct = .yes ∧ e.qualification check_35dabc10bc83_15.aspect check_35dabc10bc83_15.conduct = .no) :=
  outcomes check_35dabc10bc83_15 e
example : tests check_35dabc10bc83_15 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
