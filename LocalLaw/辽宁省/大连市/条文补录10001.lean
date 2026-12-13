import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四十条（节选）　公共信用信息工作机构、信用服务机构等应当向社会信用主体提供相关服务。
义务限定核对·接收方
-/
def check_d15e3820234d_40 : Rule :=
  ⟨"公共信用信息工作机构、信用服务机构等应当", .recipient, "向社会信用主体提供相关服务"⟩
theorem rule_d15e3820234d_40 (e : Evidence) :
    (review check_d15e3820234d_40 e = .matched ↔
      e.scope check_d15e3820234d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_d15e3820234d_40.conduct = .yes ∧ e.qualification check_d15e3820234d_40.aspect check_d15e3820234d_40.conduct = .yes) ∧
    (review check_d15e3820234d_40 e = .wrongQualification ↔
      e.scope check_d15e3820234d_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_d15e3820234d_40.conduct = .yes ∧ e.qualification check_d15e3820234d_40.aspect check_d15e3820234d_40.conduct = .no) :=
  outcomes check_d15e3820234d_40 e
example : tests check_d15e3820234d_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十二条（节选）　所得收益应当用于轨道交通建设和运营。
义务限定核对·用途限定
-/
def check_146540e08c10_12 : Rule :=
  ⟨"所得收益应当", .purpose, "用于轨道交通建设和运营"⟩
theorem rule_146540e08c10_12 (e : Evidence) :
    (review check_146540e08c10_12 e = .matched ↔
      e.scope check_146540e08c10_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_146540e08c10_12.conduct = .yes ∧ e.qualification check_146540e08c10_12.aspect check_146540e08c10_12.conduct = .yes) ∧
    (review check_146540e08c10_12 e = .wrongQualification ↔
      e.scope check_146540e08c10_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_146540e08c10_12.conduct = .yes ∧ e.qualification check_146540e08c10_12.aspect check_146540e08c10_12.conduct = .no) :=
  outcomes check_146540e08c10_12 e
example : tests check_146540e08c10_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十三条（节选）　精神障碍患者、智力障碍者、行动不便的老年人、学龄前儿童应当在健康成年人的陪护下乘车。
义务限定核对·时间地点或场合
-/
def check_146540e08c10_33 : Rule :=
  ⟨"精神障碍患者、智力障碍者、行动不便的老年人、学龄前儿童应当", .occasion, "在健康成年人的陪护下乘车"⟩
theorem rule_146540e08c10_33 (e : Evidence) :
    (review check_146540e08c10_33 e = .matched ↔
      e.scope check_146540e08c10_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_146540e08c10_33.conduct = .yes ∧ e.qualification check_146540e08c10_33.aspect check_146540e08c10_33.conduct = .yes) ∧
    (review check_146540e08c10_33 e = .wrongQualification ↔
      e.scope check_146540e08c10_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_146540e08c10_33.conduct = .yes ∧ e.qualification check_146540e08c10_33.aspect check_146540e08c10_33.conduct = .no) :=
  outcomes check_146540e08c10_33 e
example : tests check_146540e08c10_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e187019952208c3701b3
原文节选
第二十一条（节选）　通信基础设施终止使用不需要继续保留，且具备拆除条件的，电信业务经营者应当及时拆除。
义务限定核对·时机与频次
-/
def check_b27b22a96bca_21 : Rule :=
  ⟨"通信基础设施终止使用不需要继续保留，且具备拆除条件的，电信业务经营者应当", .timing, "及时拆除"⟩
theorem rule_b27b22a96bca_21 (e : Evidence) :
    (review check_b27b22a96bca_21 e = .matched ↔
      e.scope check_b27b22a96bca_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b27b22a96bca_21.conduct = .yes ∧ e.qualification check_b27b22a96bca_21.aspect check_b27b22a96bca_21.conduct = .yes) ∧
    (review check_b27b22a96bca_21 e = .wrongQualification ↔
      e.scope check_b27b22a96bca_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b27b22a96bca_21.conduct = .yes ∧ e.qualification check_b27b22a96bca_21.aspect check_b27b22a96bca_21.conduct = .no) :=
  outcomes check_b27b22a96bca_21 e
example : tests check_b27b22a96bca_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第四条（节选）　高新区应当坚持科技创新，以产业化基地为基础，发展以软件和服务外包为重点的高新技术产业、高端服务业以及其他智力密集型产业，建设具有国际竞争优势的科技新区。
义务限定核对·原则要求
-/
def check_6a15cea3ea74_4 : Rule :=
  ⟨"高新区应当", .principle, "坚持科技创新，以产业化基地为基础，发展以软件和服务外包为重点的高新技术产业、高端服务业以及其他智力密集型产业，建设具有国际竞争优势的科技新区"⟩
theorem rule_6a15cea3ea74_4 (e : Evidence) :
    (review check_6a15cea3ea74_4 e = .matched ↔
      e.scope check_6a15cea3ea74_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a15cea3ea74_4.conduct = .yes ∧ e.qualification check_6a15cea3ea74_4.aspect check_6a15cea3ea74_4.conduct = .yes) ∧
    (review check_6a15cea3ea74_4 e = .wrongQualification ↔
      e.scope check_6a15cea3ea74_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a15cea3ea74_4.conduct = .yes ∧ e.qualification check_6a15cea3ea74_4.aspect check_6a15cea3ea74_4.conduct = .no) :=
  outcomes check_6a15cea3ea74_4 e
example : tests check_6a15cea3ea74_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
