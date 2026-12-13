import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十六条（节选）　公共建筑装饰装修工程应当依法发包给具有相应资质等级的装饰装修企业。
义务限定核对·依据或标准
-/
def check_0ce9a52758d8_16 : Rule :=
  ⟨"公共建筑装饰装修工程应当", .basis, "依法发包给具有相应资质等级的装饰装修企业"⟩
theorem rule_0ce9a52758d8_16 (e : Evidence) :
    (review check_0ce9a52758d8_16 e = .matched ↔
      e.scope check_0ce9a52758d8_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ce9a52758d8_16.conduct = .yes ∧ e.qualification check_0ce9a52758d8_16.aspect check_0ce9a52758d8_16.conduct = .yes) ∧
    (review check_0ce9a52758d8_16 e = .wrongQualification ↔
      e.scope check_0ce9a52758d8_16.context = .yes ∧ e.linked = .yes ∧
      e.action check_0ce9a52758d8_16.conduct = .yes ∧ e.qualification check_0ce9a52758d8_16.aspect check_0ce9a52758d8_16.conduct = .no) :=
  outcomes check_0ce9a52758d8_16 e
example : tests check_0ce9a52758d8_16 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二十七条（节选）　因规划调整或者公共基础设施建设等公共利益需要拆除设置有效期未满的户外广告，户外广告设置人应当按照要求拆除户外广告。
义务限定核对·依据或标准
-/
def check_5ccb4ed885ae_27 : Rule :=
  ⟨"因规划调整或者公共基础设施建设等公共利益需要拆除设置有效期未满的户外广告，户外广告设置人应当", .basis, "按照要求拆除户外广告"⟩
theorem rule_5ccb4ed885ae_27 (e : Evidence) :
    (review check_5ccb4ed885ae_27 e = .matched ↔
      e.scope check_5ccb4ed885ae_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ccb4ed885ae_27.conduct = .yes ∧ e.qualification check_5ccb4ed885ae_27.aspect check_5ccb4ed885ae_27.conduct = .yes) ∧
    (review check_5ccb4ed885ae_27 e = .wrongQualification ↔
      e.scope check_5ccb4ed885ae_27.context = .yes ∧ e.linked = .yes ∧
      e.action check_5ccb4ed885ae_27.conduct = .yes ∧ e.qualification check_5ccb4ed885ae_27.aspect check_5ccb4ed885ae_27.conduct = .no) :=
  outcomes check_5ccb4ed885ae_27 e
example : tests check_5ccb4ed885ae_27 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第十二条（节选）　电梯采购人应当将产品性能、部件配置、技术保障水平、售后服务能力、质量保证承诺和信用评价等作为电梯采购的条件。
义务限定核对·处置对象
-/
def check_daae9d32e122_12 : Rule :=
  ⟨"电梯采购人应当", .subjectMatter, "将产品性能、部件配置、技术保障水平、售后服务能力、质量保证承诺和信用评价等作为电梯采购的条件"⟩
theorem rule_daae9d32e122_12 (e : Evidence) :
    (review check_daae9d32e122_12 e = .matched ↔
      e.scope check_daae9d32e122_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_daae9d32e122_12.conduct = .yes ∧ e.qualification check_daae9d32e122_12.aspect check_daae9d32e122_12.conduct = .yes) ∧
    (review check_daae9d32e122_12 e = .wrongQualification ↔
      e.scope check_daae9d32e122_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_daae9d32e122_12.conduct = .yes ∧ e.qualification check_daae9d32e122_12.aspect check_daae9d32e122_12.conduct = .no) :=
  outcomes check_daae9d32e122_12 e
example : tests check_daae9d32e122_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二十六条（节选）　电梯的维护保养应当由电梯制造单位或者依法取得相应资质的安装、改造、修理单位进行。
义务限定核对·实施方
-/
def check_daae9d32e122_26 : Rule :=
  ⟨"电梯的维护保养应当", .executor, "由电梯制造单位或者依法取得相应资质的安装、改造、修理单位进行"⟩
theorem rule_daae9d32e122_26 (e : Evidence) :
    (review check_daae9d32e122_26 e = .matched ↔
      e.scope check_daae9d32e122_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_daae9d32e122_26.conduct = .yes ∧ e.qualification check_daae9d32e122_26.aspect check_daae9d32e122_26.conduct = .yes) ∧
    (review check_daae9d32e122_26 e = .wrongQualification ↔
      e.scope check_daae9d32e122_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_daae9d32e122_26.conduct = .yes ∧ e.qualification check_daae9d32e122_26.aspect check_daae9d32e122_26.conduct = .no) :=
  outcomes check_daae9d32e122_26 e
example : tests check_daae9d32e122_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
