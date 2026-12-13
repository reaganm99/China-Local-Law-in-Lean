import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门、司法机关应当深入开展法治宣传教育，落实“谁执法谁普法”普法责任制，通过组织开展与优化营商环境工作密切相关的法律法规学习宣传和发布典型案例等方式，提高国家工作人员依法履职的能力，引导经营主体合法经营、依法维护自身合法权益，不断增强全社会的法治意识，为营造法治化营商环境提供基础性支撑。
机构身份与应办事项记录
-/
def check_b04f1925291a_48 : Rule :=
  ⟨"县级以上人民政府及其有关部门、司法机关", "深入开展法治宣传教育，落实“谁执法谁普法”普法责任制，通过组织开展与优化营商环境工作密切相关的法律法规学习宣传和发布典型案例等方式，提高国家工作人员依法履职的能力，引导经营主体合法经营、依法维护自身合法权益，不断增强全社会的法治意识，为营造法治化营商环境提供基础性支撑", .duty⟩
theorem rule_b04f1925291a_48 (e : Evidence) :
    review check_b04f1925291a_48 e = finding check_b04f1925291a_48.role true ↔ e.sameCase = true ∧
    e.identity check_b04f1925291a_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b04f1925291a_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b04f1925291a_48.office check_b04f1925291a_48.remit = .yes :=
  seen_iff check_b04f1925291a_48 e
example : tests check_b04f1925291a_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a933e75967dc
原文节选
第三十一条（节选）　各级人民政府和县级以上人民政府有关部门负责培育、扶持和规范民间文艺团队健康发展，为其提供排练场地、业务指导、信息咨询、文艺展演等服务，并为民间文化艺术人才在职称评定、学习培训、项目申报等方面提供支持。
机构身份与职责记录
-/
def check_099eb5788a1e_31 : Rule :=
  ⟨"各级人民政府和县级以上人民政府有关部门", "培育、扶持和规范民间文艺团队健康发展，为其提供排练场地、业务指导、信息咨询、文艺展演等服务，并为民间文化艺术人才在职称评定、学习培训、项目申报等方面提供支持", .responsible⟩
theorem rule_099eb5788a1e_31 (e : Evidence) :
    review check_099eb5788a1e_31 e = finding check_099eb5788a1e_31.role true ↔ e.sameCase = true ∧
    e.identity check_099eb5788a1e_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_099eb5788a1e_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_099eb5788a1e_31.office check_099eb5788a1e_31.remit = .yes :=
  seen_iff check_099eb5788a1e_31 e
example : tests check_099eb5788a1e_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第四十一条（节选）　县级以上人民政府及其交通运输主管部门、其他相关部门应当充分整合利用公路及其沿边沿线的各类资源，统筹规划，因地制宜，建立健全工作协调联动机制，鼓励引导有关市场主体有序参与，提升公路运输增值服务，推进公路与相关产业的深度融合，促进路衍经济健康发展。
机构身份与应办事项记录
-/
def check_85b302223cfa_41 : Rule :=
  ⟨"县级以上人民政府及其交通运输主管部门、其他相关部门", "充分整合利用公路及其沿边沿线的各类资源，统筹规划，因地制宜，建立健全工作协调联动机制，鼓励引导有关市场主体有序参与，提升公路运输增值服务，推进公路与相关产业的深度融合，促进路衍经济健康发展", .duty⟩
theorem rule_85b302223cfa_41 (e : Evidence) :
    review check_85b302223cfa_41 e = finding check_85b302223cfa_41.role true ↔ e.sameCase = true ∧
    e.identity check_85b302223cfa_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_85b302223cfa_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_85b302223cfa_41.office check_85b302223cfa_41.remit = .yes :=
  seen_iff check_85b302223cfa_41 e
example : tests check_85b302223cfa_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ff5022e14
原文节选
第三条（节选）　省人民政府教育行政主管部门主管全省教师工作，州、市（地区）、县（市、区）教育行政主管部门主管本地区教师工作。
机构身份与职责记录
-/
def check_3ffcf0a7a46a_3 : Rule :=
  ⟨"省人民政府教育行政主管部门", "全省教师工作，州、市（地区）、县（市、区）教育行政主管部门主管本地区教师工作", .responsible⟩
theorem rule_3ffcf0a7a46a_3 (e : Evidence) :
    review check_3ffcf0a7a46a_3 e = finding check_3ffcf0a7a46a_3.role true ↔ e.sameCase = true ∧
    e.identity check_3ffcf0a7a46a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ffcf0a7a46a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ffcf0a7a46a_3.office check_3ffcf0a7a46a_3.remit = .yes :=
  seen_iff check_3ffcf0a7a46a_3 e
example : tests check_3ffcf0a7a46a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第四十三条（节选）　负有知识产权管理职责的部门应当采取有效措施，防止违反诚实信用原则的专利申请、商标注册申请和作品登记申请等行为。
机构身份与应办事项记录
-/
def check_564b468649c5_43 : Rule :=
  ⟨"负有知识产权管理职责的部门", "采取有效措施，防止违反诚实信用原则的专利申请、商标注册申请和作品登记申请等行为", .duty⟩
theorem rule_564b468649c5_43 (e : Evidence) :
    review check_564b468649c5_43 e = finding check_564b468649c5_43.role true ↔ e.sameCase = true ∧
    e.identity check_564b468649c5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_564b468649c5_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_564b468649c5_43.office check_564b468649c5_43.remit = .yes :=
  seen_iff check_564b468649c5_43 e
example : tests check_564b468649c5_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第六条（节选）　乡镇人民政府、街道办事处负责有关社会救助的申请受理、调查审核，具体工作由社会救助经办机构或者经办人员承担。
机构身份与职责记录
-/
def check_341d47226214_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "有关社会救助的申请受理、调查审核，具体工作由社会救助经办机构或者经办人员承担", .responsible⟩
theorem rule_341d47226214_6 (e : Evidence) :
    review check_341d47226214_6 e = finding check_341d47226214_6.role true ↔ e.sameCase = true ∧
    e.identity check_341d47226214_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_341d47226214_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_341d47226214_6.office check_341d47226214_6.remit = .yes :=
  seen_iff check_341d47226214_6 e
example : tests check_341d47226214_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
