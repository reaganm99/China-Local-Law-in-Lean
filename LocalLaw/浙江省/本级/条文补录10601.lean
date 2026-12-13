import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第三十八条（节选）　每届省人民代表大会第一次会议，由计划预算审查委员会负责提出对关于上一年度国民经济和社会发展计划执行情况的报告与本年度国民经济和社会发展计划草案、关于上一年度财政预算执行情况的报告和本年度财政预算草案的审查结果报告。
明列事项的承办核对
-/
def check_c378060d1ceb_38 : Rule :=
  ⟨"每届省人民代表大会第一次会议", .matter, "计划预算审查委员会负责提出对关于上一年度国民经济和社会发展计划执行情况的报告与本年度国民经济和社会发展计划草案、关于上一年度财政预算执行情况的报告和本年度财政预算草案的审查结果报告"⟩
theorem rule_c378060d1ceb_38 (e : Evidence) :
    review check_c378060d1ceb_38 e = .recorded ↔ e.scope check_c378060d1ceb_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c378060d1ceb_38 e = .yes ∧ e.office check_c378060d1ceb_38.handling = .yes ∧
      e.action check_c378060d1ceb_38.handling = .yes :=
  recorded_iff check_c378060d1ceb_38 e
example : tests check_c378060d1ceb_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十条（节选）　省人民代表大会常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长的人选和省人民检察院检察长的人选，由主席团或者代表三十人以上联合提名。
明列事项的承办核对
-/
def check_c378060d1ceb_40 : Rule :=
  ⟨"省人民代表大会常务委员会组成人员的人选，省人民政府省长、副省长的人选，省监察委员会主任的人选，省高级人民法院院长的人选和省人民检察院检察长的人选", .matter, "主席团或者代表三十人以上联合提名"⟩
theorem rule_c378060d1ceb_40 (e : Evidence) :
    review check_c378060d1ceb_40 e = .recorded ↔ e.scope check_c378060d1ceb_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c378060d1ceb_40 e = .yes ∧ e.office check_c378060d1ceb_40.handling = .yes ∧
      e.action check_c378060d1ceb_40.handling = .yes :=
  recorded_iff check_c378060d1ceb_40 e
example : tests check_c378060d1ceb_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十六条（节选）　省人民代表大会会议进行选举和通过专门委员会成员人选的具体办法，由主席团提出，提交省人民代表大会全体会议通过。
明列事项的承办核对
-/
def check_c378060d1ceb_46 : Rule :=
  ⟨"省人民代表大会会议进行选举和通过专门委员会成员人选的具体办法", .matter, "主席团提出，提交省人民代表大会全体会议通过"⟩
theorem rule_c378060d1ceb_46 (e : Evidence) :
    review check_c378060d1ceb_46 e = .recorded ↔ e.scope check_c378060d1ceb_46.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c378060d1ceb_46 e = .yes ∧ e.office check_c378060d1ceb_46.handling = .yes ∧
      e.action check_c378060d1ceb_46.handling = .yes :=
  recorded_iff check_c378060d1ceb_46 e
example : tests check_c378060d1ceb_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第六十六条（节选）　代表在省人民代表大会会议上的发言，由秘书处编发简报发送代表。
明列事项的承办核对
-/
def check_c378060d1ceb_66 : Rule :=
  ⟨"代表在省人民代表大会会议上的发言", .matter, "秘书处编发简报发送代表"⟩
theorem rule_c378060d1ceb_66 (e : Evidence) :
    review check_c378060d1ceb_66 e = .recorded ↔ e.scope check_c378060d1ceb_66.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c378060d1ceb_66 e = .yes ∧ e.office check_c378060d1ceb_66.handling = .yes ∧
      e.action check_c378060d1ceb_66.handling = .yes :=
  recorded_iff check_c378060d1ceb_66 e
example : tests check_c378060d1ceb_66 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第二十二条（节选）　村集体经济组织开设一般账户及开设一般账户的数量，由本集体经济组织成员大会或者成员大会授权的成员代表大会应到成员过半数确定。
明列事项的承办核对
-/
def check_5d5bd3105c82_22 : Rule :=
  ⟨"村集体经济组织开设一般账户及开设一般账户的数量", .matter, "本集体经济组织成员大会或者成员大会授权的成员代表大会应到成员过半数确定"⟩
theorem rule_5d5bd3105c82_22 (e : Evidence) :
    review check_5d5bd3105c82_22 e = .recorded ↔ e.scope check_5d5bd3105c82_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5d5bd3105c82_22 e = .yes ∧ e.office check_5d5bd3105c82_22.handling = .yes ∧
      e.action check_5d5bd3105c82_22.handling = .yes :=
  recorded_iff check_5d5bd3105c82_22 e
example : tests check_5d5bd3105c82_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第八条（节选）　有关重大事项的报告，由常务委员会主任会议、人民政府、监察委员会、人民法院、人民检察院或者人民代表大会专门委员会提出。
明列事项的承办核对
-/
def check_3c66e5e410a9_8 : Rule :=
  ⟨"有关重大事项的报告", .matter, "常务委员会主任会议、人民政府、监察委员会、人民法院、人民检察院或者人民代表大会专门委员会提出"⟩
theorem rule_3c66e5e410a9_8 (e : Evidence) :
    review check_3c66e5e410a9_8 e = .recorded ↔ e.scope check_3c66e5e410a9_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_3c66e5e410a9_8 e = .yes ∧ e.office check_3c66e5e410a9_8.handling = .yes ∧
      e.action check_3c66e5e410a9_8.handling = .yes :=
  recorded_iff check_3c66e5e410a9_8 e
example : tests check_3c66e5e410a9_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第五十七条（节选）　认定户的具体标准和分户具体条件，由设区的市、县（市、区）人民政府制定。
明列事项的承办核对
-/
def check_e17812b3f9ad_57 : Rule :=
  ⟨"认定户的具体标准和分户具体条件", .matter, "设区的市、县（市、区）人民政府制定"⟩
theorem rule_e17812b3f9ad_57 (e : Evidence) :
    review check_e17812b3f9ad_57 e = .recorded ↔ e.scope check_e17812b3f9ad_57.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e17812b3f9ad_57 e = .yes ∧ e.office check_e17812b3f9ad_57.handling = .yes ∧
      e.action check_e17812b3f9ad_57.handling = .yes :=
  recorded_iff check_e17812b3f9ad_57 e
example : tests check_e17812b3f9ad_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十一条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_c36d7bfedabb_21 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出关于地方性法规草案修改稿修改情况的说明和地方性法规草案表决稿"⟩
theorem rule_c36d7bfedabb_21 (e : Evidence) :
    review check_c36d7bfedabb_21 e = .recorded ↔ e.scope check_c36d7bfedabb_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c36d7bfedabb_21 e = .yes ∧ e.office check_c36d7bfedabb_21.handling = .yes ∧
      e.action check_c36d7bfedabb_21.handling = .yes :=
  recorded_iff check_c36d7bfedabb_21 e
example : tests check_c36d7bfedabb_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第二十二条（节选）　列入省人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的，由法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿。
明示前提的承办核对
-/
def check_c36d7bfedabb_22 : Rule :=
  ⟨"列入省人民代表大会会议议程的地方性法规案经各代表团审议后，各方面意见比较一致的", .ifCase, "法制委员会根据各代表团和有关的专门委员会的审议意见，向主席团提出审议结果报告和地方性法规草案表决稿"⟩
theorem rule_c36d7bfedabb_22 (e : Evidence) :
    review check_c36d7bfedabb_22 e = .recorded ↔ e.scope check_c36d7bfedabb_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c36d7bfedabb_22 e = .yes ∧ e.office check_c36d7bfedabb_22.handling = .yes ∧
      e.action check_c36d7bfedabb_22.handling = .yes :=
  recorded_iff check_c36d7bfedabb_22 e
example : tests check_c36d7bfedabb_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第二十八条（节选）　对可能引发或者已经形成的其他重大金融风险，国家未明确风险处置责任单位的，由风险发生地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作。
明示前提的承办核对
-/
def check_2aa226d2ee0f_28 : Rule :=
  ⟨"对可能引发或者已经形成的其他重大金融风险，国家未明确风险处置责任单位的", .ifCase, "风险发生地设区的市、县（市、区）人民政府负责组织、协调有关部门开展风险处置相关工作"⟩
theorem rule_2aa226d2ee0f_28 (e : Evidence) :
    review check_2aa226d2ee0f_28 e = .recorded ↔ e.scope check_2aa226d2ee0f_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2aa226d2ee0f_28 e = .yes ∧ e.office check_2aa226d2ee0f_28.handling = .yes ∧
      e.action check_2aa226d2ee0f_28.handling = .yes :=
  recorded_iff check_2aa226d2ee0f_28 e
example : tests check_2aa226d2ee0f_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第十八条（节选）　用人单位分立、合并的，由分立、合并后的用人单位继续缴纳失业保险费。
明示前提的承办核对
-/
def check_42b2993ab379_18 : Rule :=
  ⟨"用人单位分立、合并的", .ifCase, "分立、合并后的用人单位继续缴纳失业保险费"⟩
theorem rule_42b2993ab379_18 (e : Evidence) :
    review check_42b2993ab379_18 e = .recorded ↔ e.scope check_42b2993ab379_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_42b2993ab379_18 e = .yes ∧ e.office check_42b2993ab379_18.handling = .yes ∧
      e.action check_42b2993ab379_18.handling = .yes :=
  recorded_iff check_42b2993ab379_18 e
example : tests check_42b2993ab379_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第十二条（节选）　民族乡的乡长，由建立民族乡的少数民族公民担任。
明列事项的承办核对
-/
def check_adda88e9c657_12 : Rule :=
  ⟨"民族乡的乡长", .matter, "建立民族乡的少数民族公民担任"⟩
theorem rule_adda88e9c657_12 (e : Evidence) :
    review check_adda88e9c657_12 e = .recorded ↔ e.scope check_adda88e9c657_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_adda88e9c657_12 e = .yes ∧ e.office check_adda88e9c657_12.handling = .yes ∧
      e.action check_adda88e9c657_12.handling = .yes :=
  recorded_iff check_adda88e9c657_12 e
example : tests check_adda88e9c657_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第七十三条（节选）　单位、个人骗取本条例规定的各类补贴、奖励资金的，由人力资源社会保障、财政等部门依法予以处理。
明示前提的承办核对
-/
def check_14fe127ce9b8_73 : Rule :=
  ⟨"单位、个人骗取本条例规定的各类补贴、奖励资金的", .ifCase, "人力资源社会保障、财政等部门依法予以处理"⟩
theorem rule_14fe127ce9b8_73 (e : Evidence) :
    review check_14fe127ce9b8_73 e = .recorded ↔ e.scope check_14fe127ce9b8_73.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_14fe127ce9b8_73 e = .yes ∧ e.office check_14fe127ce9b8_73.handling = .yes ∧
      e.action check_14fe127ce9b8_73.handling = .yes :=
  recorded_iff check_14fe127ce9b8_73 e
example : tests check_14fe127ce9b8_73 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第二十六条（节选）　清理病死松树所需的林木采伐许可证，由组织清理的单位按规定办理。
明列事项的承办核对
-/
def check_8c7969bfd8c5_26 : Rule :=
  ⟨"清理病死松树所需的林木采伐许可证", .matter, "组织清理的单位按规定办理"⟩
theorem rule_8c7969bfd8c5_26 (e : Evidence) :
    review check_8c7969bfd8c5_26 e = .recorded ↔ e.scope check_8c7969bfd8c5_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8c7969bfd8c5_26 e = .yes ∧ e.office check_8c7969bfd8c5_26.handling = .yes ∧
      e.action check_8c7969bfd8c5_26.handling = .yes :=
  recorded_iff check_8c7969bfd8c5_26 e
example : tests check_8c7969bfd8c5_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十九条（节选）　经批准使用林地需要采伐林木的，由用地单位或者个人向所在地县级以上林业行政主管部门申领林木采伐许可证。
明示前提的承办核对
-/
def check_1c112990b7c6_19 : Rule :=
  ⟨"经批准使用林地需要采伐林木的", .ifCase, "用地单位或者个人向所在地县级以上林业行政主管部门申领林木采伐许可证"⟩
theorem rule_1c112990b7c6_19 (e : Evidence) :
    review check_1c112990b7c6_19 e = .recorded ↔ e.scope check_1c112990b7c6_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1c112990b7c6_19 e = .yes ∧ e.office check_1c112990b7c6_19.handling = .yes ∧
      e.action check_1c112990b7c6_19.handling = .yes :=
  recorded_iff check_1c112990b7c6_19 e
example : tests check_1c112990b7c6_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第十三条（节选）　前两款规定之外的法律援助事项的申请，由申请人住所地或者工作单位所在地的法律援助机构受理。
明列事项的承办核对
-/
def check_8bd008931384_13 : Rule :=
  ⟨"前两款规定之外的法律援助事项的申请", .matter, "申请人住所地或者工作单位所在地的法律援助机构受理"⟩
theorem rule_8bd008931384_13 (e : Evidence) :
    review check_8bd008931384_13 e = .recorded ↔ e.scope check_8bd008931384_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8bd008931384_13 e = .yes ∧ e.office check_8bd008931384_13.handling = .yes ∧
      e.action check_8bd008931384_13.handling = .yes :=
  recorded_iff check_8bd008931384_13 e
example : tests check_8bd008931384_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第二十四条（节选）　海域使用权招标、拍卖、挂牌完成后，由县（市、区）海洋主管部门与中标人或者买受人签订海域使用权出让合同。
所列节点之后的承办核对
-/
def check_9f30a973ea2c_24 : Rule :=
  ⟨"海域使用权招标、拍卖、挂牌完成后", .later, "县（市、区）海洋主管部门与中标人或者买受人签订海域使用权出让合同"⟩
theorem rule_9f30a973ea2c_24 (e : Evidence) :
    review check_9f30a973ea2c_24 e = .recorded ↔ e.scope check_9f30a973ea2c_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9f30a973ea2c_24 e = .yes ∧ e.office check_9f30a973ea2c_24.handling = .yes ∧
      e.action check_9f30a973ea2c_24.handling = .yes :=
  recorded_iff check_9f30a973ea2c_24 e
example : tests check_9f30a973ea2c_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十五条（节选）　建设单位与业主签订的新建商品房销售合同中约定共用供配电设施移交给供电企业的，共用供配电设施在竣工验收合格后，由建设单位移交给供电企业。
所列节点之后的承办核对
-/
def check_db3c70e51283_55 : Rule :=
  ⟨"建设单位与业主签订的新建商品房销售合同中约定共用供配电设施移交给供电企业的，共用供配电设施在竣工验收合格后", .later, "建设单位移交给供电企业"⟩
theorem rule_db3c70e51283_55 (e : Evidence) :
    review check_db3c70e51283_55 e = .recorded ↔ e.scope check_db3c70e51283_55.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_db3c70e51283_55 e = .yes ∧ e.office check_db3c70e51283_55.handling = .yes ∧
      e.action check_db3c70e51283_55.handling = .yes :=
  recorded_iff check_db3c70e51283_55 e
example : tests check_db3c70e51283_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第十六条（节选）　用人单位分立、合并的，由分立、合并后的单位继续缴纳基本养老保险费。
明示前提的承办核对
-/
def check_e81b1a594a42_16 : Rule :=
  ⟨"用人单位分立、合并的", .ifCase, "分立、合并后的单位继续缴纳基本养老保险费"⟩
theorem rule_e81b1a594a42_16 (e : Evidence) :
    review check_e81b1a594a42_16 e = .recorded ↔ e.scope check_e81b1a594a42_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e81b1a594a42_16 e = .yes ∧ e.office check_e81b1a594a42_16.handling = .yes ∧
      e.action check_e81b1a594a42_16.handling = .yes :=
  recorded_iff check_e81b1a594a42_16 e
example : tests check_e81b1a594a42_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十七条（节选）　参保人员就业期间按时足额缴纳基本养老保险费，并符合本条例第三十一条规定条件，其退休当年计发的月基本养老金低于当地上一年度月平均基本养老金百分之六十的，由社会保险经办机构按照当地上一年度月平均基本养老金的百分之六十予以补足。
明示前提的承办核对
-/
def check_e81b1a594a42_37 : Rule :=
  ⟨"参保人员就业期间按时足额缴纳基本养老保险费，并符合本条例第三十一条规定条件，其退休当年计发的月基本养老金低于当地上一年度月平均基本养老金百分之六十的", .ifCase, "社会保险经办机构按照当地上一年度月平均基本养老金的百分之六十予以补足"⟩
theorem rule_e81b1a594a42_37 (e : Evidence) :
    review check_e81b1a594a42_37 e = .recorded ↔ e.scope check_e81b1a594a42_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e81b1a594a42_37 e = .yes ∧ e.office check_e81b1a594a42_37.handling = .yes ∧
      e.action check_e81b1a594a42_37.handling = .yes :=
  recorded_iff check_e81b1a594a42_37 e
example : tests check_e81b1a594a42_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十二条（节选）　对获得政府奖励的见义勇为人员，由批准奖励的人民政府予以表彰、颁发证书，并给予一定的物质奖励。
明列事项的承办核对
-/
def check_a218555e218d_12 : Rule :=
  ⟨"对获得政府奖励的见义勇为人员", .matter, "批准奖励的人民政府予以表彰、颁发证书，并给予一定的物质奖励"⟩
theorem rule_a218555e218d_12 (e : Evidence) :
    review check_a218555e218d_12 e = .recorded ↔ e.scope check_a218555e218d_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a218555e218d_12 e = .yes ∧ e.office check_a218555e218d_12.handling = .yes ∧
      e.action check_a218555e218d_12.handling = .yes :=
  recorded_iff check_a218555e218d_12 e
example : tests check_a218555e218d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
