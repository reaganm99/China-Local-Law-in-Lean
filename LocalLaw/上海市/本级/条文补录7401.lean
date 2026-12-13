import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《上海市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
原文节选
第五十三条（节选）　本市根据国家有关规定，促进和规范农村产权流转交易，
明列依据与办理记录核对
-/
def check_94f4eb59eabd_53 : Rule :=
  ⟨"本市", .record, .rule, "根据国家有关规定", "促进和规范农村产权流转交易"⟩
theorem rule_94f4eb59eabd_53 (e : Evidence) :
    review check_94f4eb59eabd_53 e = .matched ↔ confirmed check_94f4eb59eabd_53 e :=
  matched_iff check_94f4eb59eabd_53 e
example : tests check_94f4eb59eabd_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017789f7da8f117b
原文节选
第十六条（节选）　根据市人民代表大会常务委员会及其主任会议的要求，开展对与本委员会工作有关的重点办理的代表建议、批评、意见的跟踪督办。
明列依据与办理记录核对
-/
def check_67e45eb19923_16 : Rule :=
  ⟨"", .record, .requirement, "根据市人民代表大会常务委员会及其主任会议的要求", "开展对与本委员会工作有关的重点办理的代表建议、批评、意见的跟踪督办"⟩
theorem rule_67e45eb19923_16 (e : Evidence) :
    review check_67e45eb19923_16 e = .matched ↔ confirmed check_67e45eb19923_16 e :=
  matched_iff check_67e45eb19923_16 e
example : tests check_67e45eb19923_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二条（节选）　常务委员会坚持中国共产党的领导，依照法定职权和法定程序举行会议、开展工作。
明列依据与办理记录核对
-/
def check_38835c5162f5_2 : Rule :=
  ⟨"常务委员会坚持中国共产党的领导，", .record, .process, "依照法定职权和法定程序", "举行会议、开展工作"⟩
theorem rule_38835c5162f5_2 (e : Evidence) :
    review check_38835c5162f5_2 e = .matched ↔ confirmed check_38835c5162f5_2 e :=
  matched_iff check_38835c5162f5_2 e
example : tests check_38835c5162f5_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第二十七条（节选）　人事任免议案的提出和审议，按照《上海市人民代表大会常务委员会任免国家机关工作人员条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_38835c5162f5_27 : Rule :=
  ⟨"人事任免议案的提出和审议，", .record, .rule, "按照《上海市人民代表大会常务委员会任免国家机关工作人员条例》的有关规定", "执行"⟩
theorem rule_38835c5162f5_27 (e : Evidence) :
    review check_38835c5162f5_27 e = .matched ↔ confirmed check_38835c5162f5_27 e :=
  matched_iff check_38835c5162f5_27 e
example : tests check_38835c5162f5_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第九条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_5ebc768aea75_9 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_5ebc768aea75_9 (e : Evidence) :
    review check_5ebc768aea75_9 e = .matched ↔ confirmed check_5ebc768aea75_9 e :=
  matched_iff check_5ebc768aea75_9 e
example : tests check_5ebc768aea75_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
原文节选
第四十六条（节选）　本条例中的小企业、小型微利企业、规模以上中小企业、规模以下中小企业的认定标准，依照国家有关规定执行。
明列依据与办理记录核对
-/
def check_475433db1909_46 : Rule :=
  ⟨"本条例中的小企业、小型微利企业、规模以上中小企业、规模以下中小企业的认定标准，", .record, .rule, "依照国家有关规定", "执行"⟩
theorem rule_475433db1909_46 (e : Evidence) :
    review check_475433db1909_46 e = .matched ↔ confirmed check_475433db1909_46 e :=
  matched_iff check_475433db1909_46 e
example : tests check_475433db1909_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第七条（节选）　本市按照国家总体布局的需要，加强与其他省市的合作，
实际情况和需要核对
-/
def check_3530722c2e52_7 : Rule :=
  ⟨"本市", .record, .need, "按照国家总体布局的需要", "加强与其他省市的合作"⟩
theorem rule_3530722c2e52_7 (e : Evidence) :
    review check_3530722c2e52_7 e = .matched ↔ confirmed check_3530722c2e52_7 e :=
  matched_iff check_3530722c2e52_7 e
example : tests check_3530722c2e52_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进电子商务发展规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe68a33f8e
原文节选
第十四条（节选）　从事电子商务的企业应当根据国家有关规定取得相关证照，
明列依据与办理记录核对
-/
def check_22cbefb63cac_14 : Rule :=
  ⟨"从事电子商务的企业", .duty, .rule, "根据国家有关规定", "取得相关证照"⟩
theorem rule_22cbefb63cac_14 (e : Evidence) :
    review check_22cbefb63cac_14 e = .matched ↔ confirmed check_22cbefb63cac_14 e :=
  matched_iff check_22cbefb63cac_14 e
example : tests check_22cbefb63cac_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第七条（节选）　本市根据国家授权和商务区发展需要，开展重点领域开放的先行先试，
实际情况和需要核对
-/
def check_303415c401bf_7 : Rule :=
  ⟨"本市", .record, .need, "根据国家授权和商务区发展需要", "开展重点领域开放的先行先试"⟩
theorem rule_303415c401bf_7 (e : Evidence) :
    review check_303415c401bf_7 e = .matched ↔ confirmed check_303415c401bf_7 e :=
  matched_iff check_303415c401bf_7 e
example : tests check_303415c401bf_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进虹桥国际中央商务区发展条例》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186926061a27cd0
原文节选
第六十五条（节选）　本市根据国家要求，逐步放开金融、建筑、规划、设计等领域的外籍人员在商务区的从业限制，
明列依据与办理记录核对
-/
def check_303415c401bf_65 : Rule :=
  ⟨"本市", .record, .requirement, "根据国家要求", "逐步放开金融、建筑、规划、设计等领域的外籍人员在商务区的从业限制"⟩
theorem rule_303415c401bf_65 (e : Evidence) :
    review check_303415c401bf_65 e = .matched ↔ confirmed check_303415c401bf_65 e :=
  matched_iff check_303415c401bf_65 e
example : tests check_303415c401bf_65 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
原文节选
第二十条（节选）　示范区国土空间总体规划按照行政区划管辖权限纳入本市国土空间规划，建立规划实施的动态监测、定期评估和及时维护制度，
明列依据与办理记录核对
-/
def check_5179785fa92b_20 : Rule :=
  ⟨"示范区国土空间总体规划", .record, .plan, "按照行政区划管辖权限纳入本市国土空间规划", "建立规划实施的动态监测、定期评估和及时维护制度"⟩
theorem rule_5179785fa92b_20 (e : Evidence) :
    review check_5179785fa92b_20 e = .matched ↔ confirmed check_5179785fa92b_20 e :=
  matched_iff check_5179785fa92b_20 e
example : tests check_5179785fa92b_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市公共汽车和电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e6cc44b63647
原文节选
第三条（节选）　区人民政府和有关行政管理部门按照各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_af824487afce_3 : Rule :=
  ⟨"区人民政府和有关行政管理部门", .record, .division, "按照各自职责", "协同实施本条例"⟩
theorem rule_af824487afce_3 (e : Evidence) :
    review check_af824487afce_3 e = .matched ↔ confirmed check_af824487afce_3 e :=
  matched_iff check_af824487afce_3 e
example : tests check_af824487afce_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第十八条（节选）　公园门票、游乐设施、展览以及其他活动、有关服务设施的收费标准和审批程序，按物价管理部门的规定执行。
明列依据与办理记录核对
-/
def check_90f9289fdf52_18 : Rule :=
  ⟨"公园门票、游乐设施、展览以及其他活动、有关服务设施的收费标准和审批程序，", .record, .rule, "按物价管理部门的规定", "执行"⟩
theorem rule_90f9289fdf52_18 (e : Evidence) :
    review check_90f9289fdf52_18 e = .matched ↔ confirmed check_90f9289fdf52_18 e :=
  matched_iff check_90f9289fdf52_18 e
example : tests check_90f9289fdf52_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第十一条（节选）　辅警招聘按照发布公告、报名、资格审查、笔试（含岗位技能测试）、面试（含体能测试）、体检、综合考察、公示、签订劳动合同等程序实施。
明列依据与办理记录核对
-/
def check_69c4d6e20a33_11 : Rule :=
  ⟨"辅警招聘", .record, .process, "按照发布公告、报名、资格审查、笔试（含岗位技能测试）、面试（含体能测试）、体检、综合考察、公示、签订劳动合同等程序", "实施"⟩
theorem rule_69c4d6e20a33_11 (e : Evidence) :
    review check_69c4d6e20a33_11 e = .matched ↔ confirmed check_69c4d6e20a33_11 e :=
  matched_iff check_69c4d6e20a33_11 e
example : tests check_69c4d6e20a33_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e007d4bc477d
原文节选
第三十四条（节选）　辅警因工作受伤、致残、死亡或者患职业病的，依照工伤保险的有关规定执行。
明列依据与办理记录核对
-/
def check_69c4d6e20a33_34 : Rule :=
  ⟨"辅警因工作受伤、致残、死亡或者患职业病的，", .record, .rule, "依照工伤保险的有关规定", "执行"⟩
theorem rule_69c4d6e20a33_34 (e : Evidence) :
    review check_69c4d6e20a33_34 e = .matched ↔ confirmed check_69c4d6e20a33_34 e :=
  matched_iff check_69c4d6e20a33_34 e
example : tests check_69c4d6e20a33_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第七十一条（节选）　养老服务收费应当按照国家和本市价格管理的有关规定执行，
明列依据与办理记录核对
-/
def check_47edc0560861_71 : Rule :=
  ⟨"养老服务收费", .duty, .rule, "按照国家和本市价格管理的有关规定", "执行"⟩
theorem rule_47edc0560861_71 (e : Evidence) :
    review check_47edc0560861_71 e = .matched ↔ confirmed check_47edc0560861_71 e :=
  matched_iff check_47edc0560861_71 e
example : tests check_47edc0560861_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第四条（节选）　本市有关行政管理部门应当按照各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_b73823c17155_4 : Rule :=
  ⟨"本市有关行政管理部门", .duty, .division, "按照各自职责", "协同实施本条例"⟩
theorem rule_b73823c17155_4 (e : Evidence) :
    review check_b73823c17155_4 e = .matched ↔ confirmed check_b73823c17155_4 e :=
  matched_iff check_b73823c17155_4 e
example : tests check_b73823c17155_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第六十条（节选）　法律、行政法规对适用签订劳动合同的主体有特别规定的，按照有关规定执行。
明列依据与办理记录核对
-/
def check_0c5515efa38c_60 : Rule :=
  ⟨"法律、行政法规对适用签订劳动合同的主体有特别规定的，", .record, .rule, "按照有关规定", "执行"⟩
theorem rule_0c5515efa38c_60 (e : Evidence) :
    review check_0c5515efa38c_60 e = .matched ↔ confirmed check_0c5515efa38c_60 e :=
  matched_iff check_0c5515efa38c_60 e
example : tests check_0c5515efa38c_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第三十一条（节选）　外籍华人在本市的正当权益，按照法律、法规和本市有关规定予以保护。
明列依据与办理记录核对
-/
def check_16b1c498444e_31 : Rule :=
  ⟨"外籍华人在本市的正当权益，", .record, .rule, "按照法律、法规和本市有关规定", "予以保护"⟩
theorem rule_16b1c498444e_31 (e : Evidence) :
    review check_16b1c498444e_31 e = .matched ↔ confirmed check_16b1c498444e_31 e :=
  matched_iff check_16b1c498444e_31 e
example : tests check_16b1c498444e_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十九条（节选）　信托机构依法与经营者签订书面合同，按照合同约定和有关规定，进行信托财产保管、资金划付，
明列依据与办理记录核对
-/
def check_99fe222c87bb_19 : Rule :=
  ⟨"信托机构依法与经营者签订书面合同，", .record, .rule, "按照合同约定和有关规定", "进行信托财产保管、资金划付"⟩
theorem rule_99fe222c87bb_19 (e : Evidence) :
    review check_99fe222c87bb_19 e = .matched ↔ confirmed check_99fe222c87bb_19 e :=
  matched_iff check_99fe222c87bb_19 e
example : tests check_99fe222c87bb_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十二条（节选）　台湾同胞投资企业在本市设立地区总部的，按照有关规定，在资金管理、出入境管理、就业许可、人才引进等方面给予便利。
明列依据与办理记录核对
-/
def check_be7c0a20b66a_12 : Rule :=
  ⟨"台湾同胞投资企业在本市设立地区总部的，", .record, .rule, "按照有关规定", "在资金管理、出入境管理、就业许可、人才引进等方面给予便利"⟩
theorem rule_be7c0a20b66a_12 (e : Evidence) :
    review check_be7c0a20b66a_12 e = .matched ↔ confirmed check_be7c0a20b66a_12 e :=
  matched_iff check_be7c0a20b66a_12 e
example : tests check_be7c0a20b66a_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第六十条（节选）　常务委员会开展特定问题调查、撤职案的审议和决定的具体程序和要求等，依照监督法等法律规定执行。
明列依据与办理记录核对
-/
def check_c63def2813fc_60 : Rule :=
  ⟨"常务委员会开展特定问题调查、撤职案的审议和决定的具体程序和要求等，", .record, .rule, "依照监督法等法律规定", "执行"⟩
theorem rule_c63def2813fc_60 (e : Evidence) :
    review check_c63def2813fc_60 e = .matched ↔ confirmed check_c63def2813fc_60 e :=
  matched_iff check_c63def2813fc_60 e
example : tests check_c63def2813fc_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十九条（节选）　地下空间建设用地使用权的登记和地下建筑物、构筑物的房地产登记，按照国家和本市房地产登记的有关规定执行。
明列依据与办理记录核对
-/
def check_4e0a855a74b7_29 : Rule :=
  ⟨"地下空间建设用地使用权的登记和地下建筑物、构筑物的房地产登记，", .record, .rule, "按照国家和本市房地产登记的有关规定", "执行"⟩
theorem rule_4e0a855a74b7_29 (e : Evidence) :
    review check_4e0a855a74b7_29 e = .matched ↔ confirmed check_4e0a855a74b7_29 e :=
  matched_iff check_4e0a855a74b7_29 e
example : tests check_4e0a855a74b7_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第十一条（节选）　人力资源和社会保障等部门按照国家和本市关于促进就业有关规定，做好刑释解矫人员的就业指导、技能培训等相关工作，
明列依据与办理记录核对
-/
def check_892a2dba3afb_11 : Rule :=
  ⟨"人力资源和社会保障等部门", .record, .rule, "按照国家和本市关于促进就业有关规定", "做好刑释解矫人员的就业指导、技能培训等相关工作"⟩
theorem rule_892a2dba3afb_11 (e : Evidence) :
    review check_892a2dba3afb_11 e = .matched ↔ confirmed check_892a2dba3afb_11 e :=
  matched_iff check_892a2dba3afb_11 e
example : tests check_892a2dba3afb_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市安置帮教工作规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7866b5111666
原文节选
第十三条（节选）　参与过渡性安置基地建设的公民、法人和其他组织，按照规定享受补贴和优惠措施。
明列依据与办理记录核对
-/
def check_892a2dba3afb_13 : Rule :=
  ⟨"参与过渡性安置基地建设的公民、法人和其他组织，", .record, .rule, "按照规定", "享受补贴和优惠措施"⟩
theorem rule_892a2dba3afb_13 (e : Evidence) :
    review check_892a2dba3afb_13 e = .matched ↔ confirmed check_892a2dba3afb_13 e :=
  matched_iff check_892a2dba3afb_13 e
example : tests check_892a2dba3afb_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168db83708d0cda
原文节选
第五十九条（节选）　香港特别行政区、澳门特别行政区、台湾地区的居民在本市进行宗教活动，按照国家和本条例的有关规定执行。
明列依据与办理记录核对
-/
def check_d24e8c610dab_59 : Rule :=
  ⟨"香港特别行政区、澳门特别行政区、台湾地区的居民在本市进行宗教活动，", .record, .rule, "按照国家和本条例的有关规定", "执行"⟩
theorem rule_d24e8c610dab_59 (e : Evidence) :
    review check_d24e8c610dab_59 e = .matched ↔ confirmed check_d24e8c610dab_59 e :=
  matched_iff check_d24e8c610dab_59 e
example : tests check_d24e8c610dab_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019319d6bfb2030d
原文节选
第五十一条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照《中华人民共和国民办教育促进法》有关规定执行；
明列依据与办理记录核对
-/
def check_3cfef4b3db1f_51 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照《中华人民共和国民办教育促进法》有关规定", "执行"⟩
theorem rule_3cfef4b3db1f_51 (e : Evidence) :
    review check_3cfef4b3db1f_51 e = .matched ↔ confirmed check_3cfef4b3db1f_51 e :=
  matched_iff check_3cfef4b3db1f_51 e
example : tests check_3cfef4b3db1f_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十四条（节选）　本市加强土地高质量保护开发利用标准化体系建设，按照科学规范、系统完备、结构优化、协调配套的要求，制定国土空间规划编制、耕地保护、国土空间生态修复、土地节约集约利用等方面的标准和规范。
明列依据与办理记录核对
-/
def check_0a5e96b40015_34 : Rule :=
  ⟨"本市加强土地高质量保护开发利用标准化体系建设，", .record, .requirement, "按照科学规范、系统完备、结构优化、协调配套的要求", "制定国土空间规划编制、耕地保护、国土空间生态修复、土地节约集约利用等方面的标准和规范"⟩
theorem rule_0a5e96b40015_34 (e : Evidence) :
    review check_0a5e96b40015_34 e = .matched ↔ confirmed check_0a5e96b40015_34 e :=
  matched_iff check_0a5e96b40015_34 e
example : tests check_0a5e96b40015_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第三十七条（节选）　本市加强与长江三角洲区域相关省、市土地资源管理的协同，按照一体化、高质量的要求，在基础设施、生态环境、公共服务、产业布局等方面，
明列依据与办理记录核对
-/
def check_0a5e96b40015_37 : Rule :=
  ⟨"本市加强与长江三角洲区域相关省、市土地资源管理的协同，", .record, .requirement, "按照一体化、高质量的要求", "在基础设施、生态环境、公共服务、产业布局等方面"⟩
theorem rule_0a5e96b40015_37 (e : Evidence) :
    review check_0a5e96b40015_37 e = .matched ↔ confirmed check_0a5e96b40015_37 e :=
  matched_iff check_0a5e96b40015_37 e
example : tests check_0a5e96b40015_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十四条（节选）　有关部门应当根据归侨、侨眷及其境外亲友投资兴办的企业的需要，在政策咨询、资金扶持、信息需求等方面提供服务，
实际情况和需要核对
-/
def check_ddbce27c6e02_14 : Rule :=
  ⟨"有关部门", .duty, .need, "根据归侨、侨眷及其境外亲友投资兴办的企业的需要", "在政策咨询、资金扶持、信息需求等方面提供服务"⟩
theorem rule_ddbce27c6e02_14 (e : Evidence) :
    review check_ddbce27c6e02_14 e = .matched ↔ confirmed check_ddbce27c6e02_14 e :=
  matched_iff check_ddbce27c6e02_14 e
example : tests check_ddbce27c6e02_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第十八条（节选）　征收、征用或者拆迁归侨、侨眷在本市的私有房屋或者承租的公有居住房屋，征收人、征用人或者拆迁人应当按照国家和本市有关房屋征收、征用和拆迁的规定，告知房屋所有人或者承租人，
明列依据与办理记录核对
-/
def check_ddbce27c6e02_18 : Rule :=
  ⟨"征收、征用或者拆迁归侨、侨眷在本市的私有房屋或者承租的公有居住房屋，征收人、征用人或者拆迁人", .duty, .rule, "按照国家和本市有关房屋征收、征用和拆迁的规定", "告知房屋所有人或者承租人"⟩
theorem rule_ddbce27c6e02_18 (e : Evidence) :
    review check_ddbce27c6e02_18 e = .matched ↔ confirmed check_ddbce27c6e02_18 e :=
  matched_iff check_ddbce27c6e02_18 e
example : tests check_ddbce27c6e02_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed29f12ceb
原文节选
第十四条（节选）　中小学教师按照规定享受教龄津贴和其他津贴。
明列依据与办理记录核对
-/
def check_338df1f281c2_14 : Rule :=
  ⟨"中小学教师", .record, .rule, "按照规定", "享受教龄津贴和其他津贴"⟩
theorem rule_338df1f281c2_14 (e : Evidence) :
    review check_338df1f281c2_14 e = .matched ↔ confirmed check_338df1f281c2_14 e :=
  matched_iff check_338df1f281c2_14 e
example : tests check_338df1f281c2_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5425f1cb205e
原文节选
第五十四条（节选）　大中型公共场所的公共停车场（库）和大型居住区的停车场（库），应当按照无障碍设施工程建设标准，在便于残疾人停车的位置设置并标明无障碍停车位，
明列依据与办理记录核对
-/
def check_017a46b6a220_54 : Rule :=
  ⟨"大中型公共场所的公共停车场（库）和大型居住区的停车场（库），", .duty, .standard, "按照无障碍设施工程建设标准", "在便于残疾人停车的位置设置并标明无障碍停车位"⟩
theorem rule_017a46b6a220_54 (e : Evidence) :
    review check_017a46b6a220_54 e = .matched ↔ confirmed check_017a46b6a220_54 e :=
  matched_iff check_017a46b6a220_54 e
example : tests check_017a46b6a220_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第十条（节选）　本市按照国家东西部协作、对口支援以及对口合作部署要求，完善劳务协作相关政策措施，
明列依据与办理记录核对
-/
def check_cec54cbf2876_10 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家东西部协作、对口支援以及对口合作部署要求", "完善劳务协作相关政策措施"⟩
theorem rule_cec54cbf2876_10 (e : Evidence) :
    review check_cec54cbf2876_10 e = .matched ↔ confirmed check_cec54cbf2876_10 e :=
  matched_iff check_cec54cbf2876_10 e
example : tests check_cec54cbf2876_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第二十六条（节选）　建设单位按照规定配套建设的业主共用的体育健身设施，
明列依据与办理记录核对
-/
def check_35b03af98b37_26 : Rule :=
  ⟨"建设单位", .record, .rule, "按照规定", "配套建设的业主共用的体育健身设施"⟩
theorem rule_35b03af98b37_26 (e : Evidence) :
    review check_35b03af98b37_26 e = .matched ↔ confirmed check_35b03af98b37_26 e :=
  matched_iff check_35b03af98b37_26 e
example : tests check_35b03af98b37_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十条（节选）　从事技术交易，根据《中华人民共和国民法典》和其他有关法律、法规的规定签订技术合同。
明列依据与办理记录核对
-/
def check_2c0142faf49a_10 : Rule :=
  ⟨"从事技术交易，", .record, .rule, "根据《中华人民共和国民法典》和其他有关法律、法规的规定", "签订技术合同"⟩
theorem rule_2c0142faf49a_10 (e : Evidence) :
    review check_2c0142faf49a_10 e = .matched ↔ confirmed check_2c0142faf49a_10 e :=
  matched_iff check_2c0142faf49a_10 e
example : tests check_2c0142faf49a_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第五条（节选）　本市发展改革、生态环境、建设、规划资源、绿化市容、财政、交通、农业农村、房屋管理等行政管理部门依照各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_efc9d9465cf8_5 : Rule :=
  ⟨"本市发展改革、生态环境、建设、规划资源、绿化市容、财政、交通、农业农村、房屋管理等行政管理部门", .record, .division, "依照各自职责", "协同实施本条例"⟩
theorem rule_efc9d9465cf8_5 (e : Evidence) :
    review check_efc9d9465cf8_5 e = .matched ↔ confirmed check_efc9d9465cf8_5 e :=
  matched_iff check_efc9d9465cf8_5 e
example : tests check_efc9d9465cf8_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十条（节选）　市、区水务部门应当根据国民经济和社会发展规划，会同同级规划资源部门分别组织编制市、区排水与污水处理系统规划，
明列依据与办理记录核对
-/
def check_efc9d9465cf8_10 : Rule :=
  ⟨"市、区水务部门", .duty, .plan, "根据国民经济和社会发展规划", "会同同级规划资源部门分别组织编制市、区排水与污水处理系统规划"⟩
theorem rule_efc9d9465cf8_10 (e : Evidence) :
    review check_efc9d9465cf8_10 e = .matched ↔ confirmed check_efc9d9465cf8_10 e :=
  matched_iff check_efc9d9465cf8_10 e
example : tests check_efc9d9465cf8_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市推进国际贸易中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72003c7d088a
原文节选
第四十七条（节选）　本市根据国际通行标准，运用区块链技术，
明列依据与办理记录核对
-/
def check_3fad0a1087d9_47 : Rule :=
  ⟨"本市", .record, .standard, "根据国际通行标准", "运用区块链技术"⟩
theorem rule_3fad0a1087d9_47 (e : Evidence) :
    review check_3fad0a1087d9_47 e = .matched ↔ confirmed check_3fad0a1087d9_47 e :=
  matched_iff check_3fad0a1087d9_47 e
example : tests check_3fad0a1087d9_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第十三条（节选）　本市按照国家加快构建中国特色现代金融体系的要求，配合中央金融管理部门健全结构合理的金融市场体系、分工协作的金融机构体系、多样化专业性的金融产品和服务体系以及自主可控、安全高效的金融基础设施体系。
明列依据与办理记录核对
-/
def check_7d11432b70f0_13 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家加快构建中国特色现代金融体系的要求", "配合中央金融管理部门健全结构合理的金融市场体系、分工协作的金融机构体系、多样化专业性的金融产品和服务体系以及自主可控、安全高效的金融基础设施体系"⟩
theorem rule_7d11432b70f0_13 (e : Evidence) :
    review check_7d11432b70f0_13 e = .matched ↔ confirmed check_7d11432b70f0_13 e :=
  matched_iff check_7d11432b70f0_13 e
example : tests check_7d11432b70f0_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e2e7c047dd7
原文节选
第九条（节选）　本市根据长江三角洲区域一体化发展国家战略的要求，建立协调合作机制，
明列依据与办理记录核对
-/
def check_4201e9beaee2_9 : Rule :=
  ⟨"本市", .record, .requirement, "根据长江三角洲区域一体化发展国家战略的要求", "建立协调合作机制"⟩
theorem rule_4201e9beaee2_9 (e : Evidence) :
    review check_4201e9beaee2_9 e = .matched ↔ confirmed check_4201e9beaee2_9 e :=
  matched_iff check_4201e9beaee2_9 e
example : tests check_4201e9beaee2_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第七十三条（节选）　本市与长三角区域其他省共同开展长三角区域数据标准化体系建设，按照区域数据共享需要，共同建立数据资源目录、基础库、专题库、主题库、数据共享、数据质量和安全管理等基础性标准和规范，
实际情况和需要核对
-/
def check_73ae098bb7c2_73 : Rule :=
  ⟨"本市与长三角区域其他省共同开展长三角区域数据标准化体系建设，", .record, .need, "按照区域数据共享需要", "共同建立数据资源目录、基础库、专题库、主题库、数据共享、数据质量和安全管理等基础性标准和规范"⟩
theorem rule_73ae098bb7c2_73 (e : Evidence) :
    review check_73ae098bb7c2_73 e = .matched ↔ confirmed check_73ae098bb7c2_73 e :=
  matched_iff check_73ae098bb7c2_73 e
example : tests check_73ae098bb7c2_73 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第三十条（节选）　各区人民政府根据市旅游发展规划，编制本区旅游发展规划。
明列依据与办理记录核对
-/
def check_e522a675232f_30 : Rule :=
  ⟨"各区人民政府", .record, .plan, "根据市旅游发展规划", "编制本区旅游发展规划"⟩
theorem rule_e522a675232f_30 (e : Evidence) :
    review check_e522a675232f_30 e = .matched ↔ confirmed check_e522a675232f_30 e :=
  matched_iff check_e522a675232f_30 e
example : tests check_e522a675232f_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队、红十字会以及其他人民团体、有关社会组织，按照各自职责，协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
明列依据与办理记录核对
-/
def check_c997d5bb5253_8 : Rule :=
  ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队、红十字会以及其他人民团体、有关社会组织，", .record, .division, "按照各自职责", "协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_c997d5bb5253_8 (e : Evidence) :
    review check_c997d5bb5253_8 e = .matched ↔ confirmed check_c997d5bb5253_8 e :=
  matched_iff check_c997d5bb5253_8 e
example : tests check_c997d5bb5253_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十一条（节选）　村民委员会由本村登记参加选举的村民按照《中华人民共和国村民委员会组织法》的规定直接选举产生，
明列依据与办理记录核对
-/
def check_c9dfe2428413_11 : Rule :=
  ⟨"村民委员会由本村登记参加选举的村民", .record, .rule, "按照《中华人民共和国村民委员会组织法》的规定", "直接选举产生"⟩
theorem rule_c9dfe2428413_11 (e : Evidence) :
    review check_c9dfe2428413_11 e = .matched ↔ confirmed check_c9dfe2428413_11 e :=
  matched_iff check_c9dfe2428413_11 e
example : tests check_c9dfe2428413_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十三条（节选）　殡仪馆、公墓、骨灰堂、殡仪服务站扩大占地面积，应当按照建设审批程序向有关行政管理部门办理审批手续。
明列依据与办理记录核对
-/
def check_39929d89fc2b_13 : Rule :=
  ⟨"殡仪馆、公墓、骨灰堂、殡仪服务站扩大占地面积，", .duty, .process, "按照建设审批程序", "向有关行政管理部门办理审批手续"⟩
theorem rule_39929d89fc2b_13 (e : Evidence) :
    review check_39929d89fc2b_13 e = .matched ↔ confirmed check_39929d89fc2b_13 e :=
  matched_iff check_39929d89fc2b_13 e
example : tests check_39929d89fc2b_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第二条（节选）　民用航空的行业管理按照法律、行政法规和国家有关规定执行。
明列依据与办理记录核对
-/
def check_a263785f8cf4_2 : Rule :=
  ⟨"民用航空的行业管理", .record, .rule, "按照法律、行政法规和国家有关规定", "执行"⟩
theorem rule_a263785f8cf4_2 (e : Evidence) :
    review check_a263785f8cf4_2 e = .matched ↔ confirmed check_a263785f8cf4_2 e :=
  matched_iff check_a263785f8cf4_2 e
example : tests check_a263785f8cf4_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第四十六条（节选）　本市按照国家规定，优化跨境金融便利化措施，
明列依据与办理记录核对
-/
def check_c452535b2b0c_46 : Rule :=
  ⟨"本市", .record, .rule, "按照国家规定", "优化跨境金融便利化措施"⟩
theorem rule_c452535b2b0c_46 (e : Evidence) :
    review check_c452535b2b0c_46 e = .matched ↔ confirmed check_c452535b2b0c_46 e :=
  matched_iff check_c452535b2b0c_46 e
example : tests check_c452535b2b0c_46 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十三条（节选）　市气象主管机构会同市数据等部门按照国家和本市公共数据授权运营管理要求，推动实施公共气象数据授权运营，
明列依据与办理记录核对
-/
def check_3d1bc764b829_33 : Rule :=
  ⟨"市气象主管机构会同市数据等部门", .record, .requirement, "按照国家和本市公共数据授权运营管理要求", "推动实施公共气象数据授权运营"⟩
theorem rule_3d1bc764b829_33 (e : Evidence) :
    review check_3d1bc764b829_33 e = .matched ↔ confirmed check_3d1bc764b829_33 e :=
  matched_iff check_3d1bc764b829_33 e
example : tests check_3d1bc764b829_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第五条（节选）　上海海事局、市交通行政管理部门（以下统称海事管理机构）按照各自职责，分别负责海上搜寻救助责任区域和内河通航水域的水上搜救相关工作。
明列依据与办理记录核对
-/
def check_c2f81e80b2e6_5 : Rule :=
  ⟨"上海海事局、市交通行政管理部门（以下统称海事管理机构）", .record, .division, "按照各自职责", "分别负责海上搜寻救助责任区域和内河通航水域的水上搜救相关工作"⟩
theorem rule_c2f81e80b2e6_5 (e : Evidence) :
    review check_c2f81e80b2e6_5 e = .matched ↔ confirmed check_c2f81e80b2e6_5 e :=
  matched_iff check_c2f81e80b2e6_5 e
example : tests check_c2f81e80b2e6_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十九条（节选）　国际水路货物运输代理的管理，按照国家和本市国际货物运输代理的有关规定执行。
明列依据与办理记录核对
-/
def check_8e8be50d9280_49 : Rule :=
  ⟨"国际水路货物运输代理的管理，", .record, .rule, "按照国家和本市国际货物运输代理的有关规定", "执行"⟩
theorem rule_8e8be50d9280_49 (e : Evidence) :
    review check_8e8be50d9280_49 e = .matched ↔ confirmed check_8e8be50d9280_49 e :=
  matched_iff check_8e8be50d9280_49 e
example : tests check_8e8be50d9280_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第五条（节选）　本市各有关行政管理部门应当按照各自的职责分工，协同实施本条例。
明列依据与办理记录核对
-/
def check_b15b03ef2e8b_5 : Rule :=
  ⟨"本市各有关行政管理部门", .duty, .division, "按照各自的职责分工", "协同实施本条例"⟩
theorem rule_b15b03ef2e8b_5 (e : Evidence) :
    review check_b15b03ef2e8b_5 e = .matched ↔ confirmed check_b15b03ef2e8b_5 e :=
  matched_iff check_b15b03ef2e8b_5 e
example : tests check_b15b03ef2e8b_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第八条（节选）　依法成立的其他消费者组织，依照法律、法规及其章程的规定，开展保护消费者合法权益的活动。
明列依据与办理记录核对
-/
def check_f4f5dee5a30b_8 : Rule :=
  ⟨"依法成立的其他消费者组织，", .record, .rule, "依照法律、法规及其章程的规定", "开展保护消费者合法权益的活动"⟩
theorem rule_f4f5dee5a30b_8 (e : Evidence) :
    review check_f4f5dee5a30b_8 e = .matched ↔ confirmed check_f4f5dee5a30b_8 e :=
  matched_iff check_f4f5dee5a30b_8 e
example : tests check_f4f5dee5a30b_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第十二条（节选）　对保护和改善环境有显著成绩的单位和个人，按照国家和本市评比表彰有关规定，给予表彰、奖励。
明列依据与办理记录核对
-/
def check_5065a928fc91_12 : Rule :=
  ⟨"对保护和改善环境有显著成绩的单位和个人，", .record, .rule, "按照国家和本市评比表彰有关规定", "给予表彰、奖励"⟩
theorem rule_5065a928fc91_12 (e : Evidence) :
    review check_5065a928fc91_12 e = .matched ↔ confirmed check_5065a928fc91_12 e :=
  matched_iff check_5065a928fc91_12 e
example : tests check_5065a928fc91_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第三十三条（节选）　有害垃圾、湿垃圾、干垃圾处置单位（以下简称处置单位）应当按照分类标准接收生活垃圾，
明列依据与办理记录核对
-/
def check_247de5fb2342_33 : Rule :=
  ⟨"有害垃圾、湿垃圾、干垃圾处置单位（以下简称处置单位）", .duty, .standard, "按照分类标准", "接收生活垃圾"⟩
theorem rule_247de5fb2342_33 (e : Evidence) :
    review check_247de5fb2342_33 e = .matched ↔ confirmed check_247de5fb2342_33 e :=
  matched_iff check_247de5fb2342_33 e
example : tests check_247de5fb2342_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十七条（节选）　对在生活垃圾管理工作中做出突出贡献和优异成绩的单位和个人，按照国家和本市评比表彰有关规定，给予表彰奖励。
明列依据与办理记录核对
-/
def check_247de5fb2342_47 : Rule :=
  ⟨"对在生活垃圾管理工作中做出突出贡献和优异成绩的单位和个人，", .record, .rule, "按照国家和本市评比表彰有关规定", "给予表彰奖励"⟩
theorem rule_247de5fb2342_47 (e : Evidence) :
    review check_247de5fb2342_47 e = .matched ↔ confirmed check_247de5fb2342_47 e :=
  matched_iff check_247de5fb2342_47 e
example : tests check_247de5fb2342_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第十九条（节选）　本市按照国家要求，在创新知识产权保护工作机制和纠纷处理、涉外维权等方面先行先试，
明列依据与办理记录核对
-/
def check_e20ebd3c05f8_19 : Rule :=
  ⟨"本市", .record, .requirement, "按照国家要求", "在创新知识产权保护工作机制和纠纷处理、涉外维权等方面先行先试"⟩
theorem rule_e20ebd3c05f8_19 (e : Evidence) :
    review check_e20ebd3c05f8_19 e = .matched ↔ confirmed check_e20ebd3c05f8_19 e :=
  matched_iff check_e20ebd3c05f8_19 e
example : tests check_e20ebd3c05f8_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第八条（节选）　本市根据长江三角洲区域一体化发展国家战略的要求，加强与长三角地区在科普资源开发、信息共享、人才交流、活动和展陈等方面的协作联动，
明列依据与办理记录核对
-/
def check_0001d21d3106_8 : Rule :=
  ⟨"本市", .record, .requirement, "根据长江三角洲区域一体化发展国家战略的要求", "加强与长三角地区在科普资源开发、信息共享、人才交流、活动和展陈等方面的协作联动"⟩
theorem rule_0001d21d3106_8 (e : Evidence) :
    review check_0001d21d3106_8 e = .matched ↔ confirmed check_0001d21d3106_8 e :=
  matched_iff check_0001d21d3106_8 e
example : tests check_0001d21d3106_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第二十条（节选）　本市根据相关规定落实研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免以及开展捐赠资助科学技术活动、进口科研相关设备或者用品、开展科学技术普及等活动的税收优惠政策，
明列依据与办理记录核对
-/
def check_c4b09f2502ad_20 : Rule :=
  ⟨"本市", .record, .rule, "根据相关规定", "落实研究开发费用税前加计扣除、科研仪器设备加速折旧、技术开发和转让税收减免以及开展捐赠资助科学技术活动、进口科研相关设备或者用品、开展科学技术普及等活动的税收优惠政策"⟩
theorem rule_c4b09f2502ad_20 (e : Evidence) :
    review check_c4b09f2502ad_20 e = .matched ↔ confirmed check_c4b09f2502ad_20 e :=
  matched_iff check_c4b09f2502ad_20 e
example : tests check_c4b09f2502ad_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f478cb3491
原文节选
第十六条（节选）　外商投资企业招聘人员，按照国家和本市有关外商投资企业劳动人事管理的规定办理。
明列依据与办理记录核对
-/
def check_7e9c7fa3b794_16 : Rule :=
  ⟨"外商投资企业招聘人员，", .record, .rule, "按照国家和本市有关外商投资企业劳动人事管理的规定", "办理"⟩
theorem rule_7e9c7fa3b794_16 (e : Evidence) :
    review check_7e9c7fa3b794_16 e = .matched ↔ confirmed check_7e9c7fa3b794_16 e :=
  matched_iff check_7e9c7fa3b794_16 e
example : tests check_7e9c7fa3b794_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十四条（节选）　企业事业单位和其他组织根据统计任务需要，指定统计工作负责人及工作人员，
实际情况和需要核对
-/
def check_09241ef1afe9_14 : Rule :=
  ⟨"企业事业单位和其他组织", .record, .need, "根据统计任务需要", "指定统计工作负责人及工作人员"⟩
theorem rule_09241ef1afe9_14 (e : Evidence) :
    review check_09241ef1afe9_14 e = .matched ↔ confirmed check_09241ef1afe9_14 e :=
  matched_iff check_09241ef1afe9_14 e
example : tests check_09241ef1afe9_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaff568f7381
原文节选
第四条（节选）　本市其他有关部门，按照各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_56ed3d6c96c9_4 : Rule :=
  ⟨"本市其他有关部门，", .record, .division, "按照各自职责", "协同实施本条例"⟩
theorem rule_56ed3d6c96c9_4 (e : Evidence) :
    review check_56ed3d6c96c9_4 e = .matched ↔ confirmed check_56ed3d6c96c9_4 e :=
  matched_iff check_56ed3d6c96c9_4 e
example : tests check_56ed3d6c96c9_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第四条（节选）　本市其他有关行政管理部门按照各自职责，协同实施本条例。
明列依据与办理记录核对
-/
def check_65e3201e740e_4 : Rule :=
  ⟨"本市其他有关行政管理部门", .record, .division, "按照各自职责", "协同实施本条例"⟩
theorem rule_65e3201e740e_4 (e : Evidence) :
    review check_65e3201e740e_4 e = .matched ↔ confirmed check_65e3201e740e_4 e :=
  matched_iff check_65e3201e740e_4 e
example : tests check_65e3201e740e_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第九条（节选）　对在野生动物保护和科学研究方面成绩显著的组织和个人，按照规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_60f84f94d5f0_9 : Rule :=
  ⟨"对在野生动物保护和科学研究方面成绩显著的组织和个人，", .record, .rule, "按照规定", "给予表彰和奖励"⟩
theorem rule_60f84f94d5f0_9 (e : Evidence) :
    review check_60f84f94d5f0_9 e = .matched ↔ confirmed check_60f84f94d5f0_9 e :=
  matched_iff check_60f84f94d5f0_9 e
example : tests check_60f84f94d5f0_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五条（节选）　市和区有关行政管理部门按照各自的职责分工，协同实施本条例。
明列依据与办理记录核对
-/
def check_80cb2a349fed_5 : Rule :=
  ⟨"市和区有关行政管理部门", .record, .division, "按照各自的职责分工", "协同实施本条例"⟩
theorem rule_80cb2a349fed_5 (e : Evidence) :
    review check_80cb2a349fed_5 e = .matched ↔ confirmed check_80cb2a349fed_5 e :=
  matched_iff check_80cb2a349fed_5 e
example : tests check_80cb2a349fed_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四条（节选）　食品生产经营者应当依照法律、法规、规章和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_aabc3adf7d85_4 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "依照法律、法规、规章和食品安全标准", "从事生产经营活动"⟩
theorem rule_aabc3adf7d85_4 (e : Evidence) :
    review check_aabc3adf7d85_4 e = .matched ↔ confirmed check_aabc3adf7d85_4 e :=
  matched_iff check_aabc3adf7d85_4 e
example : tests check_aabc3adf7d85_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十条（节选）　对直接接触食品的包装材料等具有较高风险的食品相关产品，按照国家有关工业产品生产许可证管理的规定实施生产许可。
明列依据与办理记录核对
-/
def check_aabc3adf7d85_20 : Rule :=
  ⟨"对直接接触食品的包装材料等具有较高风险的食品相关产品，", .record, .rule, "按照国家有关工业产品生产许可证管理的规定", "实施生产许可"⟩
theorem rule_aabc3adf7d85_20 (e : Evidence) :
    review check_aabc3adf7d85_20 e = .matched ↔ confirmed check_aabc3adf7d85_20 e :=
  matched_iff check_aabc3adf7d85_20 e
example : tests check_aabc3adf7d85_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
