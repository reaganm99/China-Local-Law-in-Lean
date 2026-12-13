import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文节选
第十条（节选）　从业人员的健康证明应当在工作场所显著位置统一公示。
义务限定核对·时间地点或场合
-/
def check_04e56690c44c_10 : Rule :=
  ⟨"从业人员的健康证明应当", .occasion, "在工作场所显著位置统一公示"⟩
theorem rule_04e56690c44c_10 (e : Evidence) :
    (review check_04e56690c44c_10 e = .matched ↔
      e.scope check_04e56690c44c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_04e56690c44c_10.conduct = .yes ∧ e.qualification check_04e56690c44c_10.aspect check_04e56690c44c_10.conduct = .yes) ∧
    (review check_04e56690c44c_10 e = .wrongQualification ↔
      e.scope check_04e56690c44c_10.context = .yes ∧ e.linked = .yes ∧
      e.action check_04e56690c44c_10.conduct = .yes ∧ e.qualification check_04e56690c44c_10.aspect check_04e56690c44c_10.conduct = .no) :=
  outcomes check_04e56690c44c_10 e
example : tests check_04e56690c44c_10 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第四条（节选）　制定地方性法规应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障。
义务限定核对·原则要求
-/
def check_de3dc0281809_4 : Rule :=
  ⟨"制定地方性法规应当", .principle, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_de3dc0281809_4 (e : Evidence) :
    (review check_de3dc0281809_4 e = .matched ↔
      e.scope check_de3dc0281809_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_de3dc0281809_4.conduct = .yes ∧ e.qualification check_de3dc0281809_4.aspect check_de3dc0281809_4.conduct = .yes) ∧
    (review check_de3dc0281809_4 e = .wrongQualification ↔
      e.scope check_de3dc0281809_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_de3dc0281809_4.conduct = .yes ∧ e.qualification check_de3dc0281809_4.aspect check_de3dc0281809_4.conduct = .no) :=
  outcomes check_de3dc0281809_4 e
example : tests check_de3dc0281809_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《滨州市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075cbf01e7ce3
原文节选
第四条（节选）　城市绿地管理应当坚持以人为本、生态优先，政府主导、社会参与，因地制宜、突出特色的原则。
义务限定核对·原则要求
-/
def check_2047fc9d98bc_4 : Rule :=
  ⟨"城市绿地管理应当", .principle, "坚持以人为本、生态优先，政府主导、社会参与，因地制宜、突出特色的原则"⟩
theorem rule_2047fc9d98bc_4 (e : Evidence) :
    (review check_2047fc9d98bc_4 e = .matched ↔
      e.scope check_2047fc9d98bc_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_2047fc9d98bc_4.conduct = .yes ∧ e.qualification check_2047fc9d98bc_4.aspect check_2047fc9d98bc_4.conduct = .yes) ∧
    (review check_2047fc9d98bc_4 e = .wrongQualification ↔
      e.scope check_2047fc9d98bc_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_2047fc9d98bc_4.conduct = .yes ∧ e.qualification check_2047fc9d98bc_4.aspect check_2047fc9d98bc_4.conduct = .no) :=
  outcomes check_2047fc9d98bc_4 e
example : tests check_2047fc9d98bc_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
