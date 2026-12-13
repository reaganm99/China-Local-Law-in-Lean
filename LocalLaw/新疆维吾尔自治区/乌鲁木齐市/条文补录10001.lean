import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b
原文节选
第十四条（节选）　大会闭会后，专门委员会审议大会主席团交付的代表议案，先由相关工作委员会进行研究分析，提出代表议案审议工作的安排建议，专门委员会应当对工作委员会提出的代表议案审议工作的安排建议进行审议，做出决定。
义务限定核对·所涉对象
-/
def check_6c0ccca11d67_14 : Rule :=
  ⟨"大会闭会后，专门委员会审议大会主席团交付的代表议案，先由相关工作委员会进行研究分析，提出代表议案审议工作的安排建议，专门委员会应当", .target, "对工作委员会提出的代表议案审议工作的安排建议进行审议，做出决定"⟩
theorem rule_6c0ccca11d67_14 (e : Evidence) :
    (review check_6c0ccca11d67_14 e = .matched ↔
      e.scope check_6c0ccca11d67_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_6c0ccca11d67_14.conduct = .yes ∧ e.qualification check_6c0ccca11d67_14.aspect check_6c0ccca11d67_14.conduct = .yes) ∧
    (review check_6c0ccca11d67_14 e = .wrongQualification ↔
      e.scope check_6c0ccca11d67_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_6c0ccca11d67_14.conduct = .yes ∧ e.qualification check_6c0ccca11d67_14.aspect check_6c0ccca11d67_14.conduct = .no) :=
  outcomes check_6c0ccca11d67_14 e
example : tests check_6c0ccca11d67_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十七条（节选）　既有民用建筑节能改造应当根据本市经济、社会发展水平和地理气候条件等实际情况，与城市基础设施改造、旧城改造、区域性热源改造等相结合，有计划、分步骤地实施。
义务限定核对·依据或标准
-/
def check_fcff33f0bec0_17 : Rule :=
  ⟨"既有民用建筑节能改造应当", .basis, "根据本市经济、社会发展水平和地理气候条件等实际情况，与城市基础设施改造、旧城改造、区域性热源改造等相结合，有计划、分步骤地实施"⟩
theorem rule_fcff33f0bec0_17 (e : Evidence) :
    (review check_fcff33f0bec0_17 e = .matched ↔
      e.scope check_fcff33f0bec0_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcff33f0bec0_17.conduct = .yes ∧ e.qualification check_fcff33f0bec0_17.aspect check_fcff33f0bec0_17.conduct = .yes) ∧
    (review check_fcff33f0bec0_17 e = .wrongQualification ↔
      e.scope check_fcff33f0bec0_17.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcff33f0bec0_17.conduct = .yes ∧ e.qualification check_fcff33f0bec0_17.aspect check_fcff33f0bec0_17.conduct = .no) :=
  outcomes check_fcff33f0bec0_17 e
example : tests check_fcff33f0bec0_17 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第十九条（节选）　居住建筑节能改造应当在尊重建筑所有人意愿的基础上逐步实施。
义务限定核对·时间地点或场合
-/
def check_fcff33f0bec0_19 : Rule :=
  ⟨"居住建筑节能改造应当", .occasion, "在尊重建筑所有人意愿的基础上逐步实施"⟩
theorem rule_fcff33f0bec0_19 (e : Evidence) :
    (review check_fcff33f0bec0_19 e = .matched ↔
      e.scope check_fcff33f0bec0_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcff33f0bec0_19.conduct = .yes ∧ e.qualification check_fcff33f0bec0_19.aspect check_fcff33f0bec0_19.conduct = .yes) ∧
    (review check_fcff33f0bec0_19 e = .wrongQualification ↔
      e.scope check_fcff33f0bec0_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_fcff33f0bec0_19.conduct = .yes ∧ e.qualification check_fcff33f0bec0_19.aspect check_fcff33f0bec0_19.conduct = .no) :=
  outcomes check_fcff33f0bec0_19 e
example : tests check_fcff33f0bec0_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第四条（节选）　高新区应当在培育优势特色产业集群、科技创新重大平台建设、科技成果转化、人才培育引进、科技金融结合、知识产权运用与保护、面向中西亚合作创新等方面探索示范，打造丝绸之路经济带核心区创新创业示范区。
义务限定核对·时间地点或场合
-/
def check_b3838dfe8653_4 : Rule :=
  ⟨"高新区应当", .occasion, "在培育优势特色产业集群、科技创新重大平台建设、科技成果转化、人才培育引进、科技金融结合、知识产权运用与保护、面向中西亚合作创新等方面探索示范，打造丝绸之路经济带核心区创新创业示范区"⟩
theorem rule_b3838dfe8653_4 (e : Evidence) :
    (review check_b3838dfe8653_4 e = .matched ↔
      e.scope check_b3838dfe8653_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3838dfe8653_4.conduct = .yes ∧ e.qualification check_b3838dfe8653_4.aspect check_b3838dfe8653_4.conduct = .yes) ∧
    (review check_b3838dfe8653_4 e = .wrongQualification ↔
      e.scope check_b3838dfe8653_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_b3838dfe8653_4.conduct = .yes ∧ e.qualification check_b3838dfe8653_4.aspect check_b3838dfe8653_4.conduct = .no) :=
  outcomes check_b3838dfe8653_4 e
example : tests check_b3838dfe8653_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
