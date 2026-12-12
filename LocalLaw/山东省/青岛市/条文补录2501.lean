import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十三条（节选）　市、区（市）人民政府和有关部门、司法机关、群团组织、行业组织、企业应当依法维护产业工人合法权益，
行动合法性核对
-/
def check_e801fdbc44eb_33 : Rule := ⟨"市、区（市）人民政府和有关部门、司法机关、群团组织、行业组织、企业", .lawful, "依法", "维护产业工人合法权益"⟩
theorem rule_e801fdbc44eb_33 (e : Evidence) :
    review check_e801fdbc44eb_33 e = .met ↔ fulfilled check_e801fdbc44eb_33 e :=
  met_iff check_e801fdbc44eb_33 e
example : tests check_e801fdbc44eb_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市产业工人队伍建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
原文节选
第三十八条（节选）　工会应当积极履行职责，
办理程度核对
-/
def check_e801fdbc44eb_38 : Rule := ⟨"工会", .quality, "积极", "履行职责"⟩
theorem rule_e801fdbc44eb_38 (e : Evidence) :
    review check_e801fdbc44eb_38 e = .met ↔ fulfilled check_e801fdbc44eb_38 e :=
  met_iff check_e801fdbc44eb_38 e
example : tests check_e801fdbc44eb_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第十条（节选）　对实行政府指导价、政府定价的商品和服务，价格主管部门应当按照规定进行价格跟踪调查和评估。
行动与明示依据核对
-/
def check_236e3f1c5b66_10 : Rule := ⟨"对实行政府指导价、政府定价的商品和服务，价格主管部门", .reference, "按照规定", "进行价格跟踪调查和评估"⟩
theorem rule_236e3f1c5b66_10 (e : Evidence) :
    review check_236e3f1c5b66_10 e = .met ↔ fulfilled check_236e3f1c5b66_10 e :=
  met_iff check_236e3f1c5b66_10 e
example : tests check_236e3f1c5b66_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十七条（节选）　供热单位应当按照规定收取热费，
行动与明示依据核对
-/
def check_9ebeece0cf03_37 : Rule := ⟨"供热单位", .reference, "按照规定", "收取热费"⟩
theorem rule_9ebeece0cf03_37 (e : Evidence) :
    review check_9ebeece0cf03_37 e = .met ↔ fulfilled check_9ebeece0cf03_37 e :=
  met_iff check_9ebeece0cf03_37 e
example : tests check_9ebeece0cf03_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十四条（节选）　提供经营服务的停车场应当依法办理市场主体登记相关手续。
行动合法性核对
-/
def check_709e18a77cb9_34 : Rule := ⟨"提供经营服务的停车场", .lawful, "依法", "办理市场主体登记相关手续"⟩
theorem rule_709e18a77cb9_34 (e : Evidence) :
    review check_709e18a77cb9_34 e = .met ↔ fulfilled check_709e18a77cb9_34 e :=
  met_iff check_709e18a77cb9_34 e
example : tests check_709e18a77cb9_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第四十三条（节选）　对经认定为失能、半失能的老年人，应当按照规定纳入长期医疗护理保险的服务范围。
行动与明示依据核对
-/
def check_ad080f2d3d6f_43 : Rule := ⟨"对经认定为失能、半失能的老年人，", .reference, "按照规定", "纳入长期医疗护理保险的服务范围"⟩
theorem rule_ad080f2d3d6f_43 (e : Evidence) :
    review check_ad080f2d3d6f_43 e = .met ↔ fulfilled check_ad080f2d3d6f_43 e :=
  met_iff check_ad080f2d3d6f_43 e
example : tests check_ad080f2d3d6f_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第二十五条（节选）　制定城市供水价格,应当合理确定自来水、再生水和海水淡化水之间的比价关系。
办理程度核对
-/
def check_4b925ffb6665_25 : Rule := ⟨"制定城市供水价格,", .quality, "合理", "确定自来水、再生水和海水淡化水之间的比价关系"⟩
theorem rule_4b925ffb6665_25 (e : Evidence) :
    review check_4b925ffb6665_25 e = .met ↔ fulfilled check_4b925ffb6665_25 e :=
  met_iff check_4b925ffb6665_25 e
example : tests check_4b925ffb6665_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128231542651e
原文节选
第十一条（节选）　新建、扩建、改建居民区及火车站、机场、长途汽车站、客运码头和大型商业区、旅游景区（点）、文化及体育设施等场所时,建设单位应当按照规划要求建设城市公共汽车客运服务设施,并与主体工程同时投入使用。
行动与明示依据核对
-/
def check_aad1d9883f2f_11 : Rule := ⟨"新建、扩建、改建居民区及火车站、机场、长途汽车站、客运码头和大型商业区、旅游景区（点）、文化及体育设施等场所时,建设单位", .reference, "按照规划要求", "建设城市公共汽车客运服务设施,并与主体工程同时投入使用"⟩
theorem rule_aad1d9883f2f_11 (e : Evidence) :
    review check_aad1d9883f2f_11 e = .met ↔ fulfilled check_aad1d9883f2f_11 e :=
  met_iff check_aad1d9883f2f_11 e
example : tests check_aad1d9883f2f_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十一条（节选）　房管机关必须严格遵守法律和执行国家政策，
办理程度核对
-/
def check_4b8f453a6c21_11 : Rule := ⟨"房管机关", .quality, "严格", "遵守法律和执行国家政策"⟩
theorem rule_4b8f453a6c21_11 (e : Evidence) :
    review check_4b8f453a6c21_11 e = .met ↔ fulfilled check_4b8f453a6c21_11 e :=
  met_iff check_4b8f453a6c21_11 e
example : tests check_4b8f453a6c21_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第四十二条（节选）　城乡规划、城乡建设、城市管理等部门应当按照职责做好综合管廊规划、建设、运营的管理工作，
行动与明示依据核对
-/
def check_73108cbece54_42 : Rule := ⟨"城乡规划、城乡建设、城市管理等部门", .reference, "按照职责", "做好综合管廊规划、建设、运营的管理工作"⟩
theorem rule_73108cbece54_42 (e : Evidence) :
    review check_73108cbece54_42 e = .met ↔ fulfilled check_73108cbece54_42 e :=
  met_iff check_73108cbece54_42 e
example : tests check_73108cbece54_42 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十条（节选）　房地产开发企业应当按照规定缴纳城市基础设施配套费；
行动与明示依据核对
-/
def check_3758a3a7b6e2_20 : Rule := ⟨"房地产开发企业", .reference, "按照规定", "缴纳城市基础设施配套费"⟩
theorem rule_3758a3a7b6e2_20 (e : Evidence) :
    review check_3758a3a7b6e2_20 e = .met ↔ fulfilled check_3758a3a7b6e2_20 e :=
  met_iff check_3758a3a7b6e2_20 e
example : tests check_3758a3a7b6e2_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十一条（节选）　对其他配套基础设施和公共服务设施，房地产开发企业应当按照开发建设方案确定的建设进度进行建设和验收，
行动与明示依据核对
-/
def check_3758a3a7b6e2_21 : Rule := ⟨"对其他配套基础设施和公共服务设施，房地产开发企业", .reference, "按照开发建设方案", "确定的建设进度进行建设和验收"⟩
theorem rule_3758a3a7b6e2_21 (e : Evidence) :
    review check_3758a3a7b6e2_21 e = .met ↔ fulfilled check_3758a3a7b6e2_21 e :=
  met_iff check_3758a3a7b6e2_21 e
example : tests check_3758a3a7b6e2_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十九条（节选）　综合行政执法部门开展执法活动，应当严格遵守法定权限和程序，
办理程度核对
-/
def check_606dcbaa7d03_19 : Rule := ⟨"综合行政执法部门开展执法活动，", .quality, "严格", "遵守法定权限和程序"⟩
theorem rule_606dcbaa7d03_19 (e : Evidence) :
    review check_606dcbaa7d03_19 e = .met ↔ fulfilled check_606dcbaa7d03_19 e :=
  met_iff check_606dcbaa7d03_19 e
example : tests check_606dcbaa7d03_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第四十九条（节选）　被检查的单位和个人应当主动配合检查，
办理程度核对
-/
def check_4b3429cc2146_49 : Rule := ⟨"被检查的单位和个人", .quality, "主动", "配合检查"⟩
theorem rule_4b3429cc2146_49 (e : Evidence) :
    review check_4b3429cc2146_49 e = .met ↔ fulfilled check_4b3429cc2146_49 e :=
  met_iff check_4b3429cc2146_49 e
example : tests check_4b3429cc2146_49 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第十八条（节选）　从业人员一百人以上的高危生产经营单位和从业人员三百人以上的其他生产经营单位，应当依法设置安全总监。
行动合法性核对
-/
def check_95956739203e_18 : Rule := ⟨"从业人员一百人以上的高危生产经营单位和从业人员三百人以上的其他生产经营单位，", .lawful, "依法", "设置安全总监"⟩
theorem rule_95956739203e_18 (e : Evidence) :
    review check_95956739203e_18 e = .met ↔ fulfilled check_95956739203e_18 e :=
  met_iff check_95956739203e_18 e
example : tests check_95956739203e_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第三十五条（节选）　生产经营单位进行建筑外墙粉刷、喷涂、清洁以及安装等高处作业的，应当严格遵守有关安全管理规定，
办理程度核对
-/
def check_95956739203e_35 : Rule := ⟨"生产经营单位进行建筑外墙粉刷、喷涂、清洁以及安装等高处作业的，", .quality, "严格", "遵守有关安全管理规定"⟩
theorem rule_95956739203e_35 (e : Evidence) :
    review check_95956739203e_35 e = .met ↔ fulfilled check_95956739203e_35 e :=
  met_iff check_95956739203e_35 e
example : tests check_95956739203e_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国教师法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6233f2540
原文节选
第八条（节选）　教师应当按照有关规定接受继续教育。
行动与明示依据核对
-/
def check_95d79d4d917f_8 : Rule := ⟨"教师", .reference, "按照有关规定", "接受继续教育"⟩
theorem rule_95d79d4d917f_8 (e : Evidence) :
    review check_95d79d4d917f_8 e = .met ↔ fulfilled check_95d79d4d917f_8 e :=
  met_iff check_95d79d4d917f_8 e
example : tests check_95d79d4d917f_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第三条（节选）　市、区（市）劳动和社会保障行政部门以及其他有关部门应当按照职责做好民办教育的有关工作。
行动与明示依据核对
-/
def check_05729b110018_3 : Rule := ⟨"市、区（市）劳动和社会保障行政部门以及其他有关部门", .reference, "按照职责", "做好民办教育的有关工作"⟩
theorem rule_05729b110018_3 (e : Evidence) :
    review check_05729b110018_3 e = .met ↔ fulfilled check_05729b110018_3 e :=
  met_iff check_05729b110018_3 e
example : tests check_05729b110018_3 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十七条（节选）　被审计单位应当按照要求提供相关的电子数据、必要的技术文档等资料。
行动与明示依据核对
-/
def check_f4da8b1917eb_37 : Rule := ⟨"被审计单位", .reference, "按照要求", "提供相关的电子数据、必要的技术文档等资料"⟩
theorem rule_f4da8b1917eb_37 (e : Evidence) :
    review check_f4da8b1917eb_37 e = .met ↔ fulfilled check_f4da8b1917eb_37 e :=
  met_iff check_f4da8b1917eb_37 e
example : tests check_f4da8b1917eb_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第四十一条（节选）　旅游者数量可能达到景区最大承载量时，风景区管理机构应当提前公告并同时向当地人民政府报告，
行动时效性核对
-/
def check_2825c2053589_41 : Rule := ⟨"旅游者数量可能达到景区最大承载量时，风景区管理机构", .timing, "提前", "公告并同时向当地人民政府报告"⟩
theorem rule_2825c2053589_41 (e : Evidence) :
    review check_2825c2053589_41 e = .met ↔ fulfilled check_2825c2053589_41 e :=
  met_iff check_2825c2053589_41 e
example : tests check_2825c2053589_41 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十九条（节选）　生产预拌混凝土、预拌砂浆、预制构件等的企业，应当按照规定使用一定比例的建筑废弃物再生骨料。
行动与明示依据核对
-/
def check_47a0a6bebe7d_19 : Rule := ⟨"生产预拌混凝土、预拌砂浆、预制构件等的企业，", .reference, "按照规定", "使用一定比例的建筑废弃物再生骨料"⟩
theorem rule_47a0a6bebe7d_19 (e : Evidence) :
    review check_47a0a6bebe7d_19 e = .met ↔ fulfilled check_47a0a6bebe7d_19 e :=
  met_iff check_47a0a6bebe7d_19 e
example : tests check_47a0a6bebe7d_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第十七条（节选）　从事全国海岛保护规划确定的可利用无居民海岛的开发利用活动，应当依法办理无居民海岛开发利用审查批准手续，
行动合法性核对
-/
def check_73d64131dfb5_17 : Rule := ⟨"从事全国海岛保护规划确定的可利用无居民海岛的开发利用活动，", .lawful, "依法", "办理无居民海岛开发利用审查批准手续"⟩
theorem rule_73d64131dfb5_17 (e : Evidence) :
    review check_73d64131dfb5_17 e = .met ↔ fulfilled check_73d64131dfb5_17 e :=
  met_iff check_73d64131dfb5_17 e
example : tests check_73d64131dfb5_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第六条（节选）　残疾人的监护人、扶养人应当依法履行监护职责、扶养义务，
行动合法性核对
-/
def check_99d386e0fb91_6 : Rule := ⟨"残疾人的监护人、扶养人", .lawful, "依法", "履行监护职责、扶养义务"⟩
theorem rule_99d386e0fb91_6 (e : Evidence) :
    review check_99d386e0fb91_6 e = .met ↔ fulfilled check_99d386e0fb91_6 e :=
  met_iff check_99d386e0fb91_6 e
example : tests check_99d386e0fb91_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第三十六条（节选）　市场监管、建设等部门应当按照职责加强对民用建筑节能材料生产、销售、使用等环节的监督管理。
行动与明示依据核对
-/
def check_f571ba7bf12b_36 : Rule := ⟨"市场监管、建设等部门", .reference, "按照职责", "加强对民用建筑节能材料生产、销售、使用等环节的监督管理"⟩
theorem rule_f571ba7bf12b_36 (e : Evidence) :
    review check_f571ba7bf12b_36 e = .met ↔ fulfilled check_f571ba7bf12b_36 e :=
  met_iff check_f571ba7bf12b_36 e
example : tests check_f571ba7bf12b_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十一条（节选）　因公共利益确需开发利用的，应当合理利用土地资源，
办理程度核对
-/
def check_a10912f5ae98_11 : Rule := ⟨"因公共利益确需开发利用的，", .quality, "合理", "利用土地资源"⟩
theorem rule_a10912f5ae98_11 (e : Evidence) :
    review check_a10912f5ae98_11 e = .met ↔ fulfilled check_a10912f5ae98_11 e :=
  met_iff check_a10912f5ae98_11 e
example : tests check_a10912f5ae98_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十六条（节选）　浮山和太平山公园内的建设项目，应当依法办理审批手续；
行动合法性核对
-/
def check_a10912f5ae98_16 : Rule := ⟨"浮山和太平山公园内的建设项目，", .lawful, "依法", "办理审批手续"⟩
theorem rule_a10912f5ae98_16 (e : Evidence) :
    review check_a10912f5ae98_16 e = .met ↔ fulfilled check_a10912f5ae98_16 e :=
  met_iff check_a10912f5ae98_16 e
example : tests check_a10912f5ae98_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十七条（节选）　海岸带范围内的重点区域应当按照规定编制城市设计，
行动与明示依据核对
-/
def check_c4af96de9cfd_17 : Rule := ⟨"海岸带范围内的重点区域", .reference, "按照规定", "编制城市设计"⟩
theorem rule_c4af96de9cfd_17 (e : Evidence) :
    review check_c4af96de9cfd_17 e = .met ↔ fulfilled check_c4af96de9cfd_17 e :=
  met_iff check_c4af96de9cfd_17 e
example : tests check_c4af96de9cfd_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第二十条（节选）　海岸带范围内纳入生态保护红线的区域，应当严格落实生态保护红线管控措施,确保生态功能不降低、面积不减少、性质不改变。
办理程度核对
-/
def check_c4af96de9cfd_20 : Rule := ⟨"海岸带范围内纳入生态保护红线的区域，", .quality, "严格", "落实生态保护红线管控措施,确保生态功能不降低、面积不减少、性质不改变"⟩
theorem rule_c4af96de9cfd_20 (e : Evidence) :
    review check_c4af96de9cfd_20 e = .met ↔ fulfilled check_c4af96de9cfd_20 e :=
  met_iff check_c4af96de9cfd_20 e
example : tests check_c4af96de9cfd_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第四十三条（节选）　围填海项目应当依法编制海域使用论证报告和海洋环境影响报告，
行动合法性核对
-/
def check_c4af96de9cfd_43 : Rule := ⟨"围填海项目", .lawful, "依法", "编制海域使用论证报告和海洋环境影响报告"⟩
theorem rule_c4af96de9cfd_43 (e : Evidence) :
    review check_c4af96de9cfd_43 e = .met ↔ fulfilled check_c4af96de9cfd_43 e :=
  met_iff check_c4af96de9cfd_43 e
example : tests check_c4af96de9cfd_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十条（节选）　市和区（市）人民政府在核发养殖证时,应当优先安排当地的渔业生产者和政策性转产转业的捕捞渔民。
行动优先性核对
-/
def check_0072a0012f50_10 : Rule := ⟨"市和区（市）人民政府在核发养殖证时,", .priority, "优先", "安排当地的渔业生产者和政策性转产转业的捕捞渔民"⟩
theorem rule_0072a0012f50_10 (e : Evidence) :
    review check_0072a0012f50_10 e = .met ↔ fulfilled check_0072a0012f50_10 e :=
  met_iff check_0072a0012f50_10 e
example : tests check_0072a0012f50_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第十二条（节选）　给他人造成损害的,应当依法给予赔偿。
行动合法性核对
-/
def check_0072a0012f50_12 : Rule := ⟨"给他人造成损害的,", .lawful, "依法", "给予赔偿"⟩
theorem rule_0072a0012f50_12 (e : Evidence) :
    review check_0072a0012f50_12 e = .met ↔ fulfilled check_0072a0012f50_12 e :=
  met_iff check_0072a0012f50_12 e
example : tests check_0072a0012f50_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市海洋渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718712cef762b2
原文节选
第二十四条（节选）　从事捕捞作业的单位和个人,应当依法缴纳渔业资源增殖保护费。
行动合法性核对
-/
def check_0072a0012f50_24 : Rule := ⟨"从事捕捞作业的单位和个人,", .lawful, "依法", "缴纳渔业资源增殖保护费"⟩
theorem rule_0072a0012f50_24 (e : Evidence) :
    review check_0072a0012f50_24 e = .met ↔ fulfilled check_0072a0012f50_24 e :=
  met_iff check_0072a0012f50_24 e
example : tests check_0072a0012f50_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第五十八条（节选）　对于物业服务人执行政府依法实施的应急措施和其他管理措施，业主、物业使用人应当依法予以配合。
行动合法性核对
-/
def check_8eaa158c8689_58 : Rule := ⟨"对于物业服务人执行政府依法实施的应急措施和其他管理措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_8eaa158c8689_58 (e : Evidence) :
    review check_8eaa158c8689_58 e = .met ↔ fulfilled check_8eaa158c8689_58 e :=
  met_iff check_8eaa158c8689_58 e
example : tests check_8eaa158c8689_58 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第五条（节选）　广播、电视、报刊、网络等媒体应当积极宣传红十字事业，
办理程度核对
-/
def check_f178e0000861_5 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "宣传红十字事业"⟩
theorem rule_f178e0000861_5 (e : Evidence) :
    review check_f178e0000861_5 e = .met ↔ fulfilled check_f178e0000861_5 e :=
  met_iff check_f178e0000861_5 e
example : tests check_f178e0000861_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第三十九条（节选）　胶州湾沿岸陆域范围内所有组织和个人的生产、生活污水，应当限期纳入城镇排水设施。
行动时效性核对
-/
def check_d42550b1628a_39 : Rule := ⟨"胶州湾沿岸陆域范围内所有组织和个人的生产、生活污水，", .timing, "限期", "纳入城镇排水设施"⟩
theorem rule_d42550b1628a_39 (e : Evidence) :
    review check_d42550b1628a_39 e = .met ↔ fulfilled check_d42550b1628a_39 e :=
  met_iff check_d42550b1628a_39 e
example : tests check_d42550b1628a_39 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第四条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_17611a428358_4 : Rule := ⟨"公民行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_17611a428358_4 (e : Evidence) :
    review check_17611a428358_4 e = .met ↔ fulfilled check_17611a428358_4 e :=
  met_iff check_17611a428358_4 e
example : tests check_17611a428358_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第二十九条（节选）　自然资源和规划部门编制国土空间规划时，应当充分考虑饮用水水源保护需要，
办理程度核对
-/
def check_018cd44129b4_29 : Rule := ⟨"自然资源和规划部门编制国土空间规划时，", .quality, "充分", "考虑饮用水水源保护需要"⟩
theorem rule_018cd44129b4_29 (e : Evidence) :
    review check_018cd44129b4_29 e = .met ↔ fulfilled check_018cd44129b4_29 e :=
  met_iff check_018cd44129b4_29 e
example : tests check_018cd44129b4_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
