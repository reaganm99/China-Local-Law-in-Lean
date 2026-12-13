import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《海南省农产品质量安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192742ed76300e4
原文节选
第十八条（节选）　网络交易平台提供者应当对申请进入平台经营农产品的生产经营者的市场主体信息、个人身份信息等进行核验，保证其符合法定要求，并对发生在平台的农产品经营行为进行管理。
义务限定核对·所涉对象
-/
def check_bd1d39290ad4_18 : Rule :=
  ⟨"网络交易平台提供者应当", .target, "对申请进入平台经营农产品的生产经营者的市场主体信息、个人身份信息等进行核验，保证其符合法定要求，并对发生在平台的农产品经营行为进行管理"⟩
theorem rule_bd1d39290ad4_18 (e : Evidence) :
    (review check_bd1d39290ad4_18 e = .matched ↔
      e.scope check_bd1d39290ad4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd1d39290ad4_18.conduct = .yes ∧ e.qualification check_bd1d39290ad4_18.aspect check_bd1d39290ad4_18.conduct = .yes) ∧
    (review check_bd1d39290ad4_18 e = .wrongQualification ↔
      e.scope check_bd1d39290ad4_18.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd1d39290ad4_18.conduct = .yes ∧ e.qualification check_bd1d39290ad4_18.aspect check_bd1d39290ad4_18.conduct = .no) :=
  outcomes check_bd1d39290ad4_18 e
example : tests check_bd1d39290ad4_18 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第二十五条（节选）　法制委员会对重要的不同意见应当在审议结果报告中予以说明。
义务限定核对·时间地点或场合
-/
def check_f96c7ddec92d_25 : Rule :=
  ⟨"法制委员会对重要的不同意见应当", .occasion, "在审议结果报告中予以说明"⟩
theorem rule_f96c7ddec92d_25 (e : Evidence) :
    (review check_f96c7ddec92d_25 e = .matched ↔
      e.scope check_f96c7ddec92d_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_f96c7ddec92d_25.conduct = .yes ∧ e.qualification check_f96c7ddec92d_25.aspect check_f96c7ddec92d_25.conduct = .yes) ∧
    (review check_f96c7ddec92d_25 e = .wrongQualification ↔
      e.scope check_f96c7ddec92d_25.context = .yes ∧ e.linked = .yes ∧
      e.action check_f96c7ddec92d_25.conduct = .yes ∧ e.qualification check_f96c7ddec92d_25.aspect check_f96c7ddec92d_25.conduct = .no) :=
  outcomes check_f96c7ddec92d_25 e
example : tests check_f96c7ddec92d_25 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第三十二条（节选）　经审查，法制工作机构和相关专工委均认为规范性文件存在本条例第三章第二节规定情形，需要予以纠正的，法制工作机构应当依法向制定机关提出书面审查意见，要求制定机关在两个月内提出书面处理意见。
义务限定核对·依据或标准
-/
def check_df5c3177541b_32 : Rule :=
  ⟨"经审查，法制工作机构和相关专工委均认为规范性文件存在本条例第三章第二节规定情形，需要予以纠正的，法制工作机构应当", .basis, "依法向制定机关提出书面审查意见，要求制定机关在两个月内提出书面处理意见"⟩
theorem rule_df5c3177541b_32 (e : Evidence) :
    (review check_df5c3177541b_32 e = .matched ↔
      e.scope check_df5c3177541b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_df5c3177541b_32.conduct = .yes ∧ e.qualification check_df5c3177541b_32.aspect check_df5c3177541b_32.conduct = .yes) ∧
    (review check_df5c3177541b_32 e = .wrongQualification ↔
      e.scope check_df5c3177541b_32.context = .yes ∧ e.linked = .yes ∧
      e.action check_df5c3177541b_32.conduct = .yes ∧ e.qualification check_df5c3177541b_32.aspect check_df5c3177541b_32.conduct = .no) :=
  outcomes check_df5c3177541b_32 e
example : tests check_df5c3177541b_32 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第五条（节选）　举行集会、游行、示威，必须向集会、游行、示威举行地的主管机关提出书面申请，并获得许可。
义务限定核对·接收方
-/
def check_b0ec215c7918_5 : Rule :=
  ⟨"举行集会、游行、示威，必须", .recipient, "向集会、游行、示威举行地的主管机关提出书面申请，并获得许可"⟩
theorem rule_b0ec215c7918_5 (e : Evidence) :
    (review check_b0ec215c7918_5 e = .matched ↔
      e.scope check_b0ec215c7918_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0ec215c7918_5.conduct = .yes ∧ e.qualification check_b0ec215c7918_5.aspect check_b0ec215c7918_5.conduct = .yes) ∧
    (review check_b0ec215c7918_5 e = .wrongQualification ↔
      e.scope check_b0ec215c7918_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_b0ec215c7918_5.conduct = .yes ∧ e.qualification check_b0ec215c7918_5.aspect check_b0ec215c7918_5.conduct = .no) :=
  outcomes check_b0ec215c7918_5 e
example : tests check_b0ec215c7918_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第九条（节选）　财政部门和执收单位应当采取措施降低政府非税收入执收成本，改进执收方式，提高执收效率，方便缴款人缴款。
义务限定核对·行为方式
-/
def check_0c926f0b3f59_9 : Rule :=
  ⟨"财政部门和执收单位应当", .means, "采取措施降低政府非税收入执收成本，改进执收方式，提高执收效率，方便缴款人缴款"⟩
theorem rule_0c926f0b3f59_9 (e : Evidence) :
    (review check_0c926f0b3f59_9 e = .matched ↔
      e.scope check_0c926f0b3f59_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c926f0b3f59_9.conduct = .yes ∧ e.qualification check_0c926f0b3f59_9.aspect check_0c926f0b3f59_9.conduct = .yes) ∧
    (review check_0c926f0b3f59_9 e = .wrongQualification ↔
      e.scope check_0c926f0b3f59_9.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c926f0b3f59_9.conduct = .yes ∧ e.qualification check_0c926f0b3f59_9.aspect check_0c926f0b3f59_9.conduct = .no) :=
  outcomes check_0c926f0b3f59_9 e
example : tests check_0c926f0b3f59_9 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十九条（节选）　政府非税收入应当按照法律、法规规定或者审批权限确定的收入归属，纳入相应级次财政预算管理。
义务限定核对·依据或标准
-/
def check_0c926f0b3f59_19 : Rule :=
  ⟨"政府非税收入应当", .basis, "按照法律、法规规定或者审批权限确定的收入归属，纳入相应级次财政预算管理"⟩
theorem rule_0c926f0b3f59_19 (e : Evidence) :
    (review check_0c926f0b3f59_19 e = .matched ↔
      e.scope check_0c926f0b3f59_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c926f0b3f59_19.conduct = .yes ∧ e.qualification check_0c926f0b3f59_19.aspect check_0c926f0b3f59_19.conduct = .yes) ∧
    (review check_0c926f0b3f59_19 e = .wrongQualification ↔
      e.scope check_0c926f0b3f59_19.context = .yes ∧ e.linked = .yes ∧
      e.action check_0c926f0b3f59_19.conduct = .yes ∧ e.qualification check_0c926f0b3f59_19.aspect check_0c926f0b3f59_19.conduct = .no) :=
  outcomes check_0c926f0b3f59_19 e
example : tests check_0c926f0b3f59_19 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第二十条（节选）　各级林长应当向上一级林长报告责任区全面落实林长制的基本情况、工作成效、存在问题等履行职责情况。
义务限定核对·接收方
-/
def check_6da3d22aaf0e_20 : Rule :=
  ⟨"各级林长应当", .recipient, "向上一级林长报告责任区全面落实林长制的基本情况、工作成效、存在问题等履行职责情况"⟩
theorem rule_6da3d22aaf0e_20 (e : Evidence) :
    (review check_6da3d22aaf0e_20 e = .matched ↔
      e.scope check_6da3d22aaf0e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6da3d22aaf0e_20.conduct = .yes ∧ e.qualification check_6da3d22aaf0e_20.aspect check_6da3d22aaf0e_20.conduct = .yes) ∧
    (review check_6da3d22aaf0e_20 e = .wrongQualification ↔
      e.scope check_6da3d22aaf0e_20.context = .yes ∧ e.linked = .yes ∧
      e.action check_6da3d22aaf0e_20.conduct = .yes ∧ e.qualification check_6da3d22aaf0e_20.aspect check_6da3d22aaf0e_20.conduct = .no) :=
  outcomes check_6da3d22aaf0e_20 e
example : tests check_6da3d22aaf0e_20 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十二条（节选）　勘查、开采矿产资源依法应当由自然资源主管部门收取的费用，纳入财政管理，实行收支两条线。
义务限定核对·实施方
-/
def check_06c0be1e6aae_12 : Rule :=
  ⟨"勘查、开采矿产资源依法应当", .executor, "由自然资源主管部门收取的费用，纳入财政管理，实行收支两条线"⟩
theorem rule_06c0be1e6aae_12 (e : Evidence) :
    (review check_06c0be1e6aae_12 e = .matched ↔
      e.scope check_06c0be1e6aae_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_12.conduct = .yes ∧ e.qualification check_06c0be1e6aae_12.aspect check_06c0be1e6aae_12.conduct = .yes) ∧
    (review check_06c0be1e6aae_12 e = .wrongQualification ↔
      e.scope check_06c0be1e6aae_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_12.conduct = .yes ∧ e.qualification check_06c0be1e6aae_12.aspect check_06c0be1e6aae_12.conduct = .no) :=
  outcomes check_06c0be1e6aae_12 e
example : tests check_06c0be1e6aae_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十四条（节选）　探矿权应当采取招标拍卖挂牌方式出让。
义务限定核对·行为方式
-/
def check_06c0be1e6aae_14 : Rule :=
  ⟨"探矿权应当", .means, "采取招标拍卖挂牌方式出让"⟩
theorem rule_06c0be1e6aae_14 (e : Evidence) :
    (review check_06c0be1e6aae_14 e = .matched ↔
      e.scope check_06c0be1e6aae_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_14.conduct = .yes ∧ e.qualification check_06c0be1e6aae_14.aspect check_06c0be1e6aae_14.conduct = .yes) ∧
    (review check_06c0be1e6aae_14 e = .wrongQualification ↔
      e.scope check_06c0be1e6aae_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_14.conduct = .yes ∧ e.qualification check_06c0be1e6aae_14.aspect check_06c0be1e6aae_14.conduct = .no) :=
  outcomes check_06c0be1e6aae_14 e
example : tests check_06c0be1e6aae_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十九条（节选）　采矿权应当采取招标拍卖挂牌方式出让。
义务限定核对·行为方式
-/
def check_06c0be1e6aae_39 : Rule :=
  ⟨"采矿权应当", .means, "采取招标拍卖挂牌方式出让"⟩
theorem rule_06c0be1e6aae_39 (e : Evidence) :
    (review check_06c0be1e6aae_39 e = .matched ↔
      e.scope check_06c0be1e6aae_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_39.conduct = .yes ∧ e.qualification check_06c0be1e6aae_39.aspect check_06c0be1e6aae_39.conduct = .yes) ∧
    (review check_06c0be1e6aae_39 e = .wrongQualification ↔
      e.scope check_06c0be1e6aae_39.context = .yes ∧ e.linked = .yes ∧
      e.action check_06c0be1e6aae_39.conduct = .yes ∧ e.qualification check_06c0be1e6aae_39.aspect check_06c0be1e6aae_39.conduct = .no) :=
  outcomes check_06c0be1e6aae_39 e
example : tests check_06c0be1e6aae_39 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第二十四条（节选）　绿色建筑应当坚持策划、设计、施工、交付全过程一体化协同的绿色建造方式。
义务限定核对·原则要求
-/
def check_6f95e019e52d_24 : Rule :=
  ⟨"绿色建筑应当", .principle, "坚持策划、设计、施工、交付全过程一体化协同的绿色建造方式"⟩
theorem rule_6f95e019e52d_24 (e : Evidence) :
    (review check_6f95e019e52d_24 e = .matched ↔
      e.scope check_6f95e019e52d_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_6f95e019e52d_24.conduct = .yes ∧ e.qualification check_6f95e019e52d_24.aspect check_6f95e019e52d_24.conduct = .yes) ∧
    (review check_6f95e019e52d_24 e = .wrongQualification ↔
      e.scope check_6f95e019e52d_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_6f95e019e52d_24.conduct = .yes ∧ e.qualification check_6f95e019e52d_24.aspect check_6f95e019e52d_24.conduct = .no) :=
  outcomes check_6f95e019e52d_24 e
example : tests check_6f95e019e52d_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第二十四条（节选）　用人单位与职工方应当通过平等协商，建立职工工资正常增长机制，使职工的工资水平随着企业效益的提高而增长。
义务限定核对·行为方式
-/
def check_c4ae13643224_24 : Rule :=
  ⟨"用人单位与职工方应当", .means, "通过平等协商，建立职工工资正常增长机制，使职工的工资水平随着企业效益的提高而增长"⟩
theorem rule_c4ae13643224_24 (e : Evidence) :
    (review check_c4ae13643224_24 e = .matched ↔
      e.scope check_c4ae13643224_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4ae13643224_24.conduct = .yes ∧ e.qualification check_c4ae13643224_24.aspect check_c4ae13643224_24.conduct = .yes) ∧
    (review check_c4ae13643224_24 e = .wrongQualification ↔
      e.scope check_c4ae13643224_24.context = .yes ∧ e.linked = .yes ∧
      e.action check_c4ae13643224_24.conduct = .yes ∧ e.qualification check_c4ae13643224_24.aspect check_c4ae13643224_24.conduct = .no) :=
  outcomes check_c4ae13643224_24 e
example : tests check_c4ae13643224_24 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba87a760680e
原文节选
第十四条（节选）　饮用水水源保护区的范围应当根据饮用水水源保护的实际需要，按照国家饮用水水源保护区划分技术规范的要求划定。
义务限定核对·依据或标准
-/
def check_b5843ebd5bd0_14 : Rule :=
  ⟨"饮用水水源保护区的范围应当", .basis, "根据饮用水水源保护的实际需要，按照国家饮用水水源保护区划分技术规范的要求划定"⟩
theorem rule_b5843ebd5bd0_14 (e : Evidence) :
    (review check_b5843ebd5bd0_14 e = .matched ↔
      e.scope check_b5843ebd5bd0_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_b5843ebd5bd0_14.conduct = .yes ∧ e.qualification check_b5843ebd5bd0_14.aspect check_b5843ebd5bd0_14.conduct = .yes) ∧
    (review check_b5843ebd5bd0_14 e = .wrongQualification ↔
      e.scope check_b5843ebd5bd0_14.context = .yes ∧ e.linked = .yes ∧
      e.action check_b5843ebd5bd0_14.conduct = .yes ∧ e.qualification check_b5843ebd5bd0_14.aspect check_b5843ebd5bd0_14.conduct = .no) :=
  outcomes check_b5843ebd5bd0_14 e
example : tests check_b5843ebd5bd0_14 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
