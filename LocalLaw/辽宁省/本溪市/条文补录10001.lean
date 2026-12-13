import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《本溪市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b56ea1aac
原文节选
第十四条（节选）　房屋面积测绘必须由具有房屋测绘资质的测绘机构进行。
义务限定核对·实施方
-/
def check_20d1ccc376ad_14 : Rule :=
  ⟨"房屋面积测绘必须", .executor, "由具有房屋测绘资质的测绘机构进行"⟩
theorem rule_20d1ccc376ad_14 (e : Evidence) :
    (review check_20d1ccc376ad_14 e = .matched ↔
      e.scope check_20d1ccc376ad_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_20d1ccc376ad_14.conduct = .yes ∧ e.qualification check_20d1ccc376ad_14.aspect check_20d1ccc376ad_14.conduct = .yes) ∧
    (review check_20d1ccc376ad_14 e = .wrongQualification ↔
      e.scope check_20d1ccc376ad_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_20d1ccc376ad_14.conduct = .yes ∧ e.qualification check_20d1ccc376ad_14.aspect check_20d1ccc376ad_14.conduct = .no) :=
  outcomes check_20d1ccc376ad_14 e
example : tests check_20d1ccc376ad_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第三条（节选）　城市绿化应当坚持生态、景观、文化统一协调，节约资源和适地适树的原则，保护和利用原有水体、地形地貌、植被和历史文化遗址等自然、人文资源。
义务限定核对·原则要求
-/
def check_ccc165c7283c_3 : Rule :=
  ⟨"城市绿化应当", .principle, "坚持生态、景观、文化统一协调，节约资源和适地适树的原则，保护和利用原有水体、地形地貌、植被和历史文化遗址等自然、人文资源"⟩
theorem rule_ccc165c7283c_3 (e : Evidence) :
    (review check_ccc165c7283c_3 e = .matched ↔
      e.scope check_ccc165c7283c_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccc165c7283c_3.conduct = .yes ∧ e.qualification check_ccc165c7283c_3.aspect check_ccc165c7283c_3.conduct = .yes) ∧
    (review check_ccc165c7283c_3 e = .wrongQualification ↔
      e.scope check_ccc165c7283c_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_ccc165c7283c_3.conduct = .yes ∧ e.qualification check_ccc165c7283c_3.aspect check_ccc165c7283c_3.conduct = .no) :=
  outcomes check_ccc165c7283c_3 e
example : tests check_ccc165c7283c_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280319db44c0
原文节选
第三十二条（节选）　在城市公共排水管网及其附属设施覆盖范围内，排水用户应当按照城市排水规划等有关要求，将污水排入城市公共排水管网及其附属设施。
义务限定核对·依据或标准
-/
def check_e302e78354fc_32 : Rule :=
  ⟨"在城市公共排水管网及其附属设施覆盖范围内，排水用户应当", .basis, "按照城市排水规划等有关要求，将污水排入城市公共排水管网及其附属设施"⟩
theorem rule_e302e78354fc_32 (e : Evidence) :
    (review check_e302e78354fc_32 e = .matched ↔
      e.scope check_e302e78354fc_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e302e78354fc_32.conduct = .yes ∧ e.qualification check_e302e78354fc_32.aspect check_e302e78354fc_32.conduct = .yes) ∧
    (review check_e302e78354fc_32 e = .wrongQualification ↔
      e.scope check_e302e78354fc_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_e302e78354fc_32.conduct = .yes ∧ e.qualification check_e302e78354fc_32.aspect check_e302e78354fc_32.conduct = .no) :=
  outcomes check_e302e78354fc_32 e
example : tests check_e302e78354fc_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f72f1726118
原文节选
第十八条（节选）　广播、电视、报刊、网站、新型媒体等应当坚持正确的舆论导向，通过新闻、专栏、公益广告等形式，弘扬红色文化，增强全社会对红色资源保护与传承意识。
义务限定核对·原则要求
-/
def check_1358dffe842e_18 : Rule :=
  ⟨"广播、电视、报刊、网站、新型媒体等应当", .principle, "坚持正确的舆论导向，通过新闻、专栏、公益广告等形式，弘扬红色文化，增强全社会对红色资源保护与传承意识"⟩
theorem rule_1358dffe842e_18 (e : Evidence) :
    (review check_1358dffe842e_18 e = .matched ↔
      e.scope check_1358dffe842e_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_1358dffe842e_18.conduct = .yes ∧ e.qualification check_1358dffe842e_18.aspect check_1358dffe842e_18.conduct = .yes) ∧
    (review check_1358dffe842e_18 e = .wrongQualification ↔
      e.scope check_1358dffe842e_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_1358dffe842e_18.conduct = .yes ∧ e.qualification check_1358dffe842e_18.aspect check_1358dffe842e_18.conduct = .no) :=
  outcomes check_1358dffe842e_18 e
example : tests check_1358dffe842e_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪湖工业遗产群保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c525a679035f
原文节选
第二十一条（节选）　本溪湖工业遗产群应当通过创办博物馆或史实陈列馆，建设体验基地、休闲娱乐场所等形式展示和体现本溪湖工业遗产群的重要价值。
义务限定核对·行为方式
-/
def check_316188302870_21 : Rule :=
  ⟨"本溪湖工业遗产群应当", .means, "通过创办博物馆或史实陈列馆，建设体验基地、休闲娱乐场所等形式展示和体现本溪湖工业遗产群的重要价值"⟩
theorem rule_316188302870_21 (e : Evidence) :
    (review check_316188302870_21 e = .matched ↔
      e.scope check_316188302870_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_316188302870_21.conduct = .yes ∧ e.qualification check_316188302870_21.aspect check_316188302870_21.conduct = .yes) ∧
    (review check_316188302870_21 e = .wrongQualification ↔
      e.scope check_316188302870_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_316188302870_21.conduct = .yes ∧ e.qualification check_316188302870_21.aspect check_316188302870_21.conduct = .no) :=
  outcomes check_316188302870_21 e
example : tests check_316188302870_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
