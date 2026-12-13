import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第八条（节选）　市人民代表大会换届后，提请人应当在两个月内提请市人大常委会决定任命市人民政府的秘书长、局长、主任等组成人员和市中级人民法院的院长、市人民检察院的分院检察长。
义务限定核对·时间地点或场合
-/
def check_989fe93b7488_8 : Rule :=
  ⟨"市人民代表大会换届后，提请人应当", .occasion, "在两个月内提请市人大常委会决定任命市人民政府的秘书长、局长、主任等组成人员和市中级人民法院的院长、市人民检察院的分院检察长"⟩
theorem rule_989fe93b7488_8 (e : Evidence) :
    (review check_989fe93b7488_8 e = .matched ↔
      e.scope check_989fe93b7488_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_989fe93b7488_8.conduct = .yes ∧ e.qualification check_989fe93b7488_8.aspect check_989fe93b7488_8.conduct = .yes) ∧
    (review check_989fe93b7488_8 e = .wrongQualification ↔
      e.scope check_989fe93b7488_8.context = .yes ∧ e.linked = .yes ∧
      e.action check_989fe93b7488_8.conduct = .yes ∧ e.qualification check_989fe93b7488_8.aspect check_989fe93b7488_8.conduct = .no) :=
  outcomes check_989fe93b7488_8 e
example : tests check_989fe93b7488_8 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三条（节选）　执法检查应当按照《中华人民共和国各级人民代表大会常务委员会监督法》规定的原则，监督和支持法律、法规或者相关法律制度实施主管机关依法行使职权，促进依法行政、依法监察、公正司法。
义务限定核对·依据或标准
-/
def check_9b878f7b56ad_3 : Rule :=
  ⟨"执法检查应当", .basis, "按照《中华人民共和国各级人民代表大会常务委员会监督法》规定的原则，监督和支持法律、法规或者相关法律制度实施主管机关依法行使职权，促进依法行政、依法监察、公正司法"⟩
theorem rule_9b878f7b56ad_3 (e : Evidence) :
    (review check_9b878f7b56ad_3 e = .matched ↔
      e.scope check_9b878f7b56ad_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b878f7b56ad_3.conduct = .yes ∧ e.qualification check_9b878f7b56ad_3.aspect check_9b878f7b56ad_3.conduct = .yes) ∧
    (review check_9b878f7b56ad_3 e = .wrongQualification ↔
      e.scope check_9b878f7b56ad_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_9b878f7b56ad_3.conduct = .yes ∧ e.qualification check_9b878f7b56ad_3.aspect check_9b878f7b56ad_3.conduct = .no) :=
  outcomes check_9b878f7b56ad_3 e
example : tests check_9b878f7b56ad_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第七条（节选）　市场主体在生产经营活动中应当遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，承担生态环境保护、消费者权益保护等社会责任，接受政府和社会公众的监督。
义务限定核对·依据或标准
-/
def check_f1fa9058ea0b_7 : Rule :=
  ⟨"市场主体在生产经营活动中应当", .basis, "遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，承担生态环境保护、消费者权益保护等社会责任，接受政府和社会公众的监督"⟩
theorem rule_f1fa9058ea0b_7 (e : Evidence) :
    (review check_f1fa9058ea0b_7 e = .matched ↔
      e.scope check_f1fa9058ea0b_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_f1fa9058ea0b_7.conduct = .yes ∧ e.qualification check_f1fa9058ea0b_7.aspect check_f1fa9058ea0b_7.conduct = .yes) ∧
    (review check_f1fa9058ea0b_7 e = .wrongQualification ↔
      e.scope check_f1fa9058ea0b_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_f1fa9058ea0b_7.conduct = .yes ∧ e.qualification check_f1fa9058ea0b_7.aspect check_f1fa9058ea0b_7.conduct = .no) :=
  outcomes check_f1fa9058ea0b_7 e
example : tests check_f1fa9058ea0b_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第四十五条（节选）　市住房公积金管理中心应当根据单位缴存住房公积金以及职工缴存、提取、使用住房公积金等信息，建立住房公积金信用管理系统，并按照规定与相关信用信息系统相衔接。
义务限定核对·依据或标准
-/
def check_545467a8a381_45 : Rule :=
  ⟨"市住房公积金管理中心应当", .basis, "根据单位缴存住房公积金以及职工缴存、提取、使用住房公积金等信息，建立住房公积金信用管理系统，并按照规定与相关信用信息系统相衔接"⟩
theorem rule_545467a8a381_45 (e : Evidence) :
    (review check_545467a8a381_45 e = .matched ↔
      e.scope check_545467a8a381_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_545467a8a381_45.conduct = .yes ∧ e.qualification check_545467a8a381_45.aspect check_545467a8a381_45.conduct = .yes) ∧
    (review check_545467a8a381_45 e = .wrongQualification ↔
      e.scope check_545467a8a381_45.context = .yes ∧ e.linked = .yes ∧
      e.action check_545467a8a381_45.conduct = .yes ∧ e.qualification check_545467a8a381_45.aspect check_545467a8a381_45.conduct = .no) :=
  outcomes check_545467a8a381_45 e
example : tests check_545467a8a381_45 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十三条（节选）　报刊、广播、电视及网络媒体应当坚持正确的舆论导向，开展精神文明宣传教育，传播精神文明建设先进事迹和经验做法，制作刊播精神文明建设公益广告，发挥舆论引导和监督作用。
义务限定核对·原则要求
-/
def check_11b3d906f18f_33 : Rule :=
  ⟨"报刊、广播、电视及网络媒体应当", .principle, "坚持正确的舆论导向，开展精神文明宣传教育，传播精神文明建设先进事迹和经验做法，制作刊播精神文明建设公益广告，发挥舆论引导和监督作用"⟩
theorem rule_11b3d906f18f_33 (e : Evidence) :
    (review check_11b3d906f18f_33 e = .matched ↔
      e.scope check_11b3d906f18f_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_11b3d906f18f_33.conduct = .yes ∧ e.qualification check_11b3d906f18f_33.aspect check_11b3d906f18f_33.conduct = .yes) ∧
    (review check_11b3d906f18f_33 e = .wrongQualification ↔
      e.scope check_11b3d906f18f_33.context = .yes ∧ e.linked = .yes ∧
      e.action check_11b3d906f18f_33.conduct = .yes ∧ e.qualification check_11b3d906f18f_33.aspect check_11b3d906f18f_33.conduct = .no) :=
  outcomes check_11b3d906f18f_33 e
example : tests check_11b3d906f18f_33 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十九条（节选）　向农业劳动者和农业生产经营组织推广的农业技术，必须在推广地区经过试验证明具有先进性、适用性和安全性。
义务限定核对·时间地点或场合
-/
def check_dbe5e9489fa4_19 : Rule :=
  ⟨"向农业劳动者和农业生产经营组织推广的农业技术，必须", .occasion, "在推广地区经过试验证明具有先进性、适用性和安全性"⟩
theorem rule_dbe5e9489fa4_19 (e : Evidence) :
    (review check_dbe5e9489fa4_19 e = .matched ↔
      e.scope check_dbe5e9489fa4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_dbe5e9489fa4_19.conduct = .yes ∧ e.qualification check_dbe5e9489fa4_19.aspect check_dbe5e9489fa4_19.conduct = .yes) ∧
    (review check_dbe5e9489fa4_19 e = .wrongQualification ↔
      e.scope check_dbe5e9489fa4_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_dbe5e9489fa4_19.conduct = .yes ∧ e.qualification check_dbe5e9489fa4_19.aspect check_dbe5e9489fa4_19.conduct = .no) :=
  outcomes check_dbe5e9489fa4_19 e
example : tests check_dbe5e9489fa4_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十五条（节选）　工会会员应当按照有关标准按月交纳会费。
义务限定核对·依据或标准
-/
def check_e3ecc4fc9aeb_35 : Rule :=
  ⟨"工会会员应当", .basis, "按照有关标准按月交纳会费"⟩
theorem rule_e3ecc4fc9aeb_35 (e : Evidence) :
    (review check_e3ecc4fc9aeb_35 e = .matched ↔
      e.scope check_e3ecc4fc9aeb_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3ecc4fc9aeb_35.conduct = .yes ∧ e.qualification check_e3ecc4fc9aeb_35.aspect check_e3ecc4fc9aeb_35.conduct = .yes) ∧
    (review check_e3ecc4fc9aeb_35 e = .wrongQualification ↔
      e.scope check_e3ecc4fc9aeb_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3ecc4fc9aeb_35.conduct = .yes ∧ e.qualification check_e3ecc4fc9aeb_35.aspect check_e3ecc4fc9aeb_35.conduct = .no) :=
  outcomes check_e3ecc4fc9aeb_35 e
example : tests check_e3ecc4fc9aeb_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第二十六条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点、路线以及其他事项和平地进行。
义务限定核对·依据或标准
-/
def check_630fae7820ff_26 : Rule :=
  ⟨"集会、游行、示威应当", .basis, "按照许可的目的、方式、标语、口号、起止时间、地点、路线以及其他事项和平地进行"⟩
theorem rule_630fae7820ff_26 (e : Evidence) :
    (review check_630fae7820ff_26 e = .matched ↔
      e.scope check_630fae7820ff_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_630fae7820ff_26.conduct = .yes ∧ e.qualification check_630fae7820ff_26.aspect check_630fae7820ff_26.conduct = .yes) ∧
    (review check_630fae7820ff_26 e = .wrongQualification ↔
      e.scope check_630fae7820ff_26.context = .yes ∧ e.linked = .yes ∧
      e.action check_630fae7820ff_26.conduct = .yes ∧ e.qualification check_630fae7820ff_26.aspect check_630fae7820ff_26.conduct = .no) :=
  outcomes check_630fae7820ff_26 e
example : tests check_630fae7820ff_26 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十八条（节选）　市和区、县审计机关应当根据法律、法规规定的审计职权和审计管辖范围，按照本级人民政府和上一级审计机关的要求，结合本地区的实际情况，编制本级的年度审计项目和专项审计调查项目的审计计划，报上一级审计机关备案。
义务限定核对·依据或标准
-/
def check_6a4c89ac941f_18 : Rule :=
  ⟨"市和区、县审计机关应当", .basis, "根据法律、法规规定的审计职权和审计管辖范围，按照本级人民政府和上一级审计机关的要求，结合本地区的实际情况，编制本级的年度审计项目和专项审计调查项目的审计计划，报上一级审计机关备案"⟩
theorem rule_6a4c89ac941f_18 (e : Evidence) :
    (review check_6a4c89ac941f_18 e = .matched ↔
      e.scope check_6a4c89ac941f_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a4c89ac941f_18.conduct = .yes ∧ e.qualification check_6a4c89ac941f_18.aspect check_6a4c89ac941f_18.conduct = .yes) ∧
    (review check_6a4c89ac941f_18 e = .wrongQualification ↔
      e.scope check_6a4c89ac941f_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_6a4c89ac941f_18.conduct = .yes ∧ e.qualification check_6a4c89ac941f_18.aspect check_6a4c89ac941f_18.conduct = .no) :=
  outcomes check_6a4c89ac941f_18 e
example : tests check_6a4c89ac941f_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第五条（节选）　建设工程质量应当在安全性、耐久性、使用功能和节能环保等方面，符合国家和本市的相关标准和要求。
义务限定核对·时间地点或场合
-/
def check_300eb0c46c61_5 : Rule :=
  ⟨"建设工程质量应当", .occasion, "在安全性、耐久性、使用功能和节能环保等方面，符合国家和本市的相关标准和要求"⟩
theorem rule_300eb0c46c61_5 (e : Evidence) :
    (review check_300eb0c46c61_5 e = .matched ↔
      e.scope check_300eb0c46c61_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_300eb0c46c61_5.conduct = .yes ∧ e.qualification check_300eb0c46c61_5.aspect check_300eb0c46c61_5.conduct = .yes) ∧
    (review check_300eb0c46c61_5 e = .wrongQualification ↔
      e.scope check_300eb0c46c61_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_300eb0c46c61_5.conduct = .yes ∧ e.qualification check_300eb0c46c61_5.aspect check_300eb0c46c61_5.conduct = .no) :=
  outcomes check_300eb0c46c61_5 e
example : tests check_300eb0c46c61_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十八条（节选）　市级政府投资年度计划、政府投资项目审批和实施以及监督检查的信息应当依法公开。
义务限定核对·依据或标准
-/
def check_b1a2fea0e82d_48 : Rule :=
  ⟨"市级政府投资年度计划、政府投资项目审批和实施以及监督检查的信息应当", .basis, "依法公开"⟩
theorem rule_b1a2fea0e82d_48 (e : Evidence) :
    (review check_b1a2fea0e82d_48 e = .matched ↔
      e.scope check_b1a2fea0e82d_48.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1a2fea0e82d_48.conduct = .yes ∧ e.qualification check_b1a2fea0e82d_48.aspect check_b1a2fea0e82d_48.conduct = .yes) ∧
    (review check_b1a2fea0e82d_48 e = .wrongQualification ↔
      e.scope check_b1a2fea0e82d_48.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1a2fea0e82d_48.conduct = .yes ∧ e.qualification check_b1a2fea0e82d_48.aspect check_b1a2fea0e82d_48.conduct = .no) :=
  outcomes check_b1a2fea0e82d_48 e
example : tests check_b1a2fea0e82d_48 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十五条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照国家和本市有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。
义务限定核对·依据或标准
-/
def check_e3984df81cb9_35 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当", .basis, "参照国家和本市有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作"⟩
theorem rule_e3984df81cb9_35 (e : Evidence) :
    (review check_e3984df81cb9_35 e = .matched ↔
      e.scope check_e3984df81cb9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3984df81cb9_35.conduct = .yes ∧ e.qualification check_e3984df81cb9_35.aspect check_e3984df81cb9_35.conduct = .yes) ∧
    (review check_e3984df81cb9_35 e = .wrongQualification ↔
      e.scope check_e3984df81cb9_35.context = .yes ∧ e.linked = .yes ∧
      e.action check_e3984df81cb9_35.conduct = .yes ∧ e.qualification check_e3984df81cb9_35.aspect check_e3984df81cb9_35.conduct = .no) :=
  outcomes check_e3984df81cb9_35 e
example : tests check_e3984df81cb9_35 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十一条（节选）　投票结束后，所有投票箱应当于当日集中在选举大会会场现场开启，公开唱票、计票。
义务限定核对·时间地点或场合
-/
def check_86e101a0c174_31 : Rule :=
  ⟨"投票结束后，所有投票箱应当", .occasion, "于当日集中在选举大会会场现场开启，公开唱票、计票"⟩
theorem rule_86e101a0c174_31 (e : Evidence) :
    (review check_86e101a0c174_31 e = .matched ↔
      e.scope check_86e101a0c174_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_86e101a0c174_31.conduct = .yes ∧ e.qualification check_86e101a0c174_31.aspect check_86e101a0c174_31.conduct = .yes) ∧
    (review check_86e101a0c174_31 e = .wrongQualification ↔
      e.scope check_86e101a0c174_31.context = .yes ∧ e.linked = .yes ∧
      e.action check_86e101a0c174_31.conduct = .yes ∧ e.qualification check_86e101a0c174_31.aspect check_86e101a0c174_31.conduct = .no) :=
  outcomes check_86e101a0c174_31 e
example : tests check_86e101a0c174_31 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四条（节选）　市和区、县人民政府应当坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展规划和计划，制定鼓励与扶持政策，加大对捐资举办的民办学校和出资人不要求取得合理回报的民办学校的支持力度，为民办教育事业的发展创造条件、提供服务。
义务限定核对·原则要求
-/
def check_34d0618c519f_4 : Rule :=
  ⟨"市和区、县人民政府应当", .principle, "坚持积极鼓励、大力支持、正确引导、依法管理的方针，将民办教育事业纳入国民经济和社会发展规划和计划，制定鼓励与扶持政策，加大对捐资举办的民办学校和出资人不要求取得合理回报的民办学校的支持力度，为民办教育事业的发展创造条件、提供服务"⟩
theorem rule_34d0618c519f_4 (e : Evidence) :
    (review check_34d0618c519f_4 e = .matched ↔
      e.scope check_34d0618c519f_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_34d0618c519f_4.conduct = .yes ∧ e.qualification check_34d0618c519f_4.aspect check_34d0618c519f_4.conduct = .yes) ∧
    (review check_34d0618c519f_4 e = .wrongQualification ↔
      e.scope check_34d0618c519f_4.context = .yes ∧ e.linked = .yes ∧
      e.action check_34d0618c519f_4.conduct = .yes ∧ e.qualification check_34d0618c519f_4.aspect check_34d0618c519f_4.conduct = .no) :=
  outcomes check_34d0618c519f_4 e
example : tests check_34d0618c519f_4 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019111fff831348a
原文节选
第三条（节选）　气候资源保护和开发利用应当遵循自然生态规律，坚持统筹规划、保护优先、合理利用、趋利避害的原则，预防和减轻人类活动对气候以及自然生态的不利影响。
义务限定核对·依据或标准
-/
def check_b1d0296d60e2_3 : Rule :=
  ⟨"气候资源保护和开发利用应当", .basis, "遵循自然生态规律，坚持统筹规划、保护优先、合理利用、趋利避害的原则，预防和减轻人类活动对气候以及自然生态的不利影响"⟩
theorem rule_b1d0296d60e2_3 (e : Evidence) :
    (review check_b1d0296d60e2_3 e = .matched ↔
      e.scope check_b1d0296d60e2_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1d0296d60e2_3.conduct = .yes ∧ e.qualification check_b1d0296d60e2_3.aspect check_b1d0296d60e2_3.conduct = .yes) ∧
    (review check_b1d0296d60e2_3 e = .wrongQualification ↔
      e.scope check_b1d0296d60e2_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_b1d0296d60e2_3.conduct = .yes ∧ e.qualification check_b1d0296d60e2_3.aspect check_b1d0296d60e2_3.conduct = .no) :=
  outcomes check_b1d0296d60e2_3 e
example : tests check_b1d0296d60e2_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十条（节选）　市和区人民政府及其有关部门、人民法院、人民检察院等应当坚持源头预防，将预防矛盾纠纷贯穿于重大决策、行政执法、司法等全过程，减少矛盾纠纷的产生。
义务限定核对·原则要求
-/
def check_2aa8d306f41a_20 : Rule :=
  ⟨"市和区人民政府及其有关部门、人民法院、人民检察院等应当", .principle, "坚持源头预防，将预防矛盾纠纷贯穿于重大决策、行政执法、司法等全过程，减少矛盾纠纷的产生"⟩
theorem rule_2aa8d306f41a_20 (e : Evidence) :
    (review check_2aa8d306f41a_20 e = .matched ↔
      e.scope check_2aa8d306f41a_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_2aa8d306f41a_20.conduct = .yes ∧ e.qualification check_2aa8d306f41a_20.aspect check_2aa8d306f41a_20.conduct = .yes) ∧
    (review check_2aa8d306f41a_20 e = .wrongQualification ↔
      e.scope check_2aa8d306f41a_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_2aa8d306f41a_20.conduct = .yes ∧ e.qualification check_2aa8d306f41a_20.aspect check_2aa8d306f41a_20.conduct = .no) :=
  outcomes check_2aa8d306f41a_20 e
example : tests check_2aa8d306f41a_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十八条（节选）　公共信用管理机构、信用服务机构等应当向信用主体免费提供自身社会信用信息查询服务。
义务限定核对·接收方
-/
def check_3f085cebdfae_38 : Rule :=
  ⟨"公共信用管理机构、信用服务机构等应当", .recipient, "向信用主体免费提供自身社会信用信息查询服务"⟩
theorem rule_3f085cebdfae_38 (e : Evidence) :
    (review check_3f085cebdfae_38 e = .matched ↔
      e.scope check_3f085cebdfae_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_3f085cebdfae_38.conduct = .yes ∧ e.qualification check_3f085cebdfae_38.aspect check_3f085cebdfae_38.conduct = .yes) ∧
    (review check_3f085cebdfae_38 e = .wrongQualification ↔
      e.scope check_3f085cebdfae_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_3f085cebdfae_38.conduct = .yes ∧ e.qualification check_3f085cebdfae_38.aspect check_3f085cebdfae_38.conduct = .no) :=
  outcomes check_3f085cebdfae_38 e
example : tests check_3f085cebdfae_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72fb38400eb0
原文节选
第三条（节选）　职业教育产教融合应当坚持中国共产党的领导，坚持政府引导、行业指导、校企为主、社会参与，坚持以教促产、以产助教，形成职业教育和产业有效对接、良性互动的发展格局。
义务限定核对·原则要求
-/
def check_d81165adba48_3 : Rule :=
  ⟨"职业教育产教融合应当", .principle, "坚持中国共产党的领导，坚持政府引导、行业指导、校企为主、社会参与，坚持以教促产、以产助教，形成职业教育和产业有效对接、良性互动的发展格局"⟩
theorem rule_d81165adba48_3 (e : Evidence) :
    (review check_d81165adba48_3 e = .matched ↔
      e.scope check_d81165adba48_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d81165adba48_3.conduct = .yes ∧ e.qualification check_d81165adba48_3.aspect check_d81165adba48_3.conduct = .yes) ∧
    (review check_d81165adba48_3 e = .wrongQualification ↔
      e.scope check_d81165adba48_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_d81165adba48_3.conduct = .yes ∧ e.qualification check_d81165adba48_3.aspect check_d81165adba48_3.conduct = .no) :=
  outcomes check_d81165adba48_3 e
example : tests check_d81165adba48_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第七条（节选）　广播、电视、报刊、网络等媒体应当及时、客观报道见义勇为先进事迹，刊播见义勇为公益广告，积极宣传和弘扬见义勇为精神。
义务限定核对·时机与频次
-/
def check_43572fc1f7f1_7 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", .timing, "及时、客观报道见义勇为先进事迹，刊播见义勇为公益广告，积极宣传和弘扬见义勇为精神"⟩
theorem rule_43572fc1f7f1_7 (e : Evidence) :
    (review check_43572fc1f7f1_7 e = .matched ↔
      e.scope check_43572fc1f7f1_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_43572fc1f7f1_7.conduct = .yes ∧ e.qualification check_43572fc1f7f1_7.aspect check_43572fc1f7f1_7.conduct = .yes) ∧
    (review check_43572fc1f7f1_7 e = .wrongQualification ↔
      e.scope check_43572fc1f7f1_7.context = .yes ∧ e.linked = .yes ∧
      e.action check_43572fc1f7f1_7.conduct = .yes ∧ e.qualification check_43572fc1f7f1_7.aspect check_43572fc1f7f1_7.conduct = .no) :=
  outcomes check_43572fc1f7f1_7 e
example : tests check_43572fc1f7f1_7 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第二十一条（节选）　包车客运、旅游客运运行线路一端应当在车籍所在地。
义务限定核对·时间地点或场合
-/
def check_b31ded5f9ff3_21 : Rule :=
  ⟨"包车客运、旅游客运运行线路一端应当", .occasion, "在车籍所在地"⟩
theorem rule_b31ded5f9ff3_21 (e : Evidence) :
    (review check_b31ded5f9ff3_21 e = .matched ↔
      e.scope check_b31ded5f9ff3_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b31ded5f9ff3_21.conduct = .yes ∧ e.qualification check_b31ded5f9ff3_21.aspect check_b31ded5f9ff3_21.conduct = .yes) ∧
    (review check_b31ded5f9ff3_21 e = .wrongQualification ↔
      e.scope check_b31ded5f9ff3_21.context = .yes ∧ e.linked = .yes ∧
      e.action check_b31ded5f9ff3_21.conduct = .yes ∧ e.qualification check_b31ded5f9ff3_21.aspect check_b31ded5f9ff3_21.conduct = .no) :=
  outcomes check_b31ded5f9ff3_21 e
example : tests check_b31ded5f9ff3_21 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十三条（节选）　市、区人大常委会财经预算工作机构应当就预算初步方案开展调查研究，听取人大代表、专家学者等有关方面对预算执行情况及预算草案初步方案的意见和建议，结合人民群众关心的热点难点问题、审计查出的突出问题等，提出年度预算分析报告，作为本级人大财经委员会提出初步审查意见的重要参考。
义务限定核对·所涉对象
-/
def check_83d7a4b95db2_13 : Rule :=
  ⟨"市、区人大常委会财经预算工作机构应当", .target, "就预算初步方案开展调查研究，听取人大代表、专家学者等有关方面对预算执行情况及预算草案初步方案的意见和建议，结合人民群众关心的热点难点问题、审计查出的突出问题等，提出年度预算分析报告，作为本级人大财经委员会提出初步审查意见的重要参考"⟩
theorem rule_83d7a4b95db2_13 (e : Evidence) :
    (review check_83d7a4b95db2_13 e = .matched ↔
      e.scope check_83d7a4b95db2_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_83d7a4b95db2_13.conduct = .yes ∧ e.qualification check_83d7a4b95db2_13.aspect check_83d7a4b95db2_13.conduct = .yes) ∧
    (review check_83d7a4b95db2_13 e = .wrongQualification ↔
      e.scope check_83d7a4b95db2_13.context = .yes ∧ e.linked = .yes ∧
      e.action check_83d7a4b95db2_13.conduct = .yes ∧ e.qualification check_83d7a4b95db2_13.aspect check_83d7a4b95db2_13.conduct = .no) :=
  outcomes check_83d7a4b95db2_13 e
example : tests check_83d7a4b95db2_13 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
