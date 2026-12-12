import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十二条（节选）　集中实施行政许可、行政处罚和行政强制的具体事项，应当按照规定报批，实行清单管理，并向社会公布。
并列公开核对
-/
def check_42a3bf1a96dd_12 : Rule := ⟨"集中实施行政许可、行政处罚和行政强制的具体事项，", "按照规定报批，实行清单管理", .audience "向社会", "公布"⟩
theorem rule_42a3bf1a96dd_12 (e : Evidence) :
    review check_42a3bf1a96dd_12 e = .met ↔ fulfilled check_42a3bf1a96dd_12 e :=
  met_iff check_42a3bf1a96dd_12 e
example : tests check_42a3bf1a96dd_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第十二条（节选）　县级以上人民政府及其教育行政部门对长期在农村、贫困地区、少数民族地区工作的教师，应当予以关心、帮助，在工资、职务（职称）等方面实行倾斜政策，逐步提高津补贴标准，并通过多种形式妥善解决其住房困难。
并列行为核对
-/
def check_ff0a24b463c4_12 : Rule := ⟨"县级以上人民政府及其教育行政部门对长期在农村、贫困地区、少数民族地区工作的教师，", "予以关心、帮助，在工资、职务（职称）等方面实行倾斜政策，逐步提高津补贴标准", .none, "通过多种形式妥善解决其住房困难"⟩
theorem rule_ff0a24b463c4_12 (e : Evidence) :
    review check_ff0a24b463c4_12 e = .met ↔ fulfilled check_ff0a24b463c4_12 e :=
  met_iff check_ff0a24b463c4_12 e
example : tests check_ff0a24b463c4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第二十一条（节选）　乡镇人民代表大会会议经费、代表活动经费、选举工作经费、办公经费应当列入财政预算并予以保证，
并列行为核对
-/
def check_520d7301fdcd_21 : Rule := ⟨"乡镇人民代表大会会议经费、代表活动经费、选举工作经费、办公经费", "列入财政预算", .none, "予以保证"⟩
theorem rule_520d7301fdcd_21 (e : Evidence) :
    review check_520d7301fdcd_21 e = .met ↔ fulfilled check_520d7301fdcd_21 e :=
  met_iff check_520d7301fdcd_21 e
example : tests check_520d7301fdcd_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第四十一条（节选）　县级以上人民政府人力资源和社会保障主管部门以及有关部门应当公开举报投诉方式，对举报投诉依法及时处理，并将处理结果予以反馈。
并列行为核对
-/
def check_e89c8cff8cf9_41 : Rule := ⟨"县级以上人民政府人力资源和社会保障主管部门以及有关部门", "公开举报投诉方式，对举报投诉依法及时处理", .none, "将处理结果予以反馈"⟩
theorem rule_e89c8cff8cf9_41 (e : Evidence) :
    review check_e89c8cff8cf9_41 e = .met ↔ fulfilled check_e89c8cff8cf9_41 e :=
  met_iff check_e89c8cff8cf9_41 e
example : tests check_e89c8cff8cf9_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第五十四条（节选）　设区的市、自治州的人民代表大会及其常务委员会制定的地方性法规，自治州、自治县人民代表大会制定的自治条例、单行条例，应当报请省人民代表大会常务委员会批准，并附送有关报告、说明及参考资料。
并列行为核对
-/
def check_52bf21deac90_54 : Rule := ⟨"设区的市、自治州的人民代表大会及其常务委员会制定的地方性法规，自治州、自治县人民代表大会制定的自治条例、单行条例，", "报请省人民代表大会常务委员会批准", .none, "附送有关报告、说明及参考资料"⟩
theorem rule_52bf21deac90_54 (e : Evidence) :
    review check_52bf21deac90_54 e = .met ↔ fulfilled check_52bf21deac90_54 e :=
  met_iff check_52bf21deac90_54 e
example : tests check_52bf21deac90_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十二条（节选）　报请批准的地方性法规、自治条例、单行条例在交付常务委员会会议表决前，报请批准机关要求撤回的，应当提出书面报告，说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_52bf21deac90_62 : Rule := ⟨"报请批准的地方性法规、自治条例、单行条例在交付常务委员会会议表决前，报请批准机关要求撤回的，", "提出书面报告，说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_52bf21deac90_62 (e : Evidence) :
    review check_52bf21deac90_62 e = .met ↔ fulfilled check_52bf21deac90_62 e :=
  met_iff check_52bf21deac90_62 e
example : tests check_52bf21deac90_62 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十条（节选）　提案人提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参考资料；
并列行为核对
-/
def check_52bf21deac90_70 : Rule := ⟨"提案人提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参考资料"⟩
theorem rule_52bf21deac90_70 (e : Evidence) :
    review check_52bf21deac90_70 e = .met ↔ fulfilled check_52bf21deac90_70 e :=
  met_iff check_52bf21deac90_70 e
example : tests check_52bf21deac90_70 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十五条（节选）　地方性法规、法规性决定通过后，有关法规实施机关应当起草法规实施工作方案，明确责任主体、工作任务、完成时限、实施实践基地等内容，并征求法制委员会、有关专门委员会、常务委员会工作机构和相关部门、单位的意见，
并列行为核对
-/
def check_52bf21deac90_75 : Rule := ⟨"地方性法规、法规性决定通过后，有关法规实施机关", "起草法规实施工作方案，明确责任主体、工作任务、完成时限、实施实践基地等内容", .none, "征求法制委员会、有关专门委员会、常务委员会工作机构和相关部门、单位的意见"⟩
theorem rule_52bf21deac90_75 (e : Evidence) :
    review check_52bf21deac90_75 e = .met ↔ fulfilled check_52bf21deac90_75 e :=
  met_iff check_52bf21deac90_75 e
example : tests check_52bf21deac90_75 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9f1a6bf4b6c
原文节选
第三十三条（节选）　常委会会议审议后，半数以上的组成人员对报告不满意的，有关机关应当作出说明，改进工作，并在以后的常委会会议上重新报告。
并列行为核对
-/
def check_38997af1f283_33 : Rule := ⟨"常委会会议审议后，半数以上的组成人员对报告不满意的，有关机关", "作出说明，改进工作", .none, "在以后的常委会会议上重新报告"⟩
theorem rule_38997af1f283_33 (e : Evidence) :
    review check_38997af1f283_33 e = .met ↔ fulfilled check_38997af1f283_33 e :=
  met_iff check_38997af1f283_33 e
example : tests check_38997af1f283_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十一条（节选）　代表建议、批评和意见的办理情况，应当向常务委员会报告，并印发下次省人民代表大会会议。
并列行为核对
-/
def check_84590a6880d3_31 : Rule := ⟨"代表建议、批评和意见的办理情况，", "向常务委员会报告", .none, "印发下次省人民代表大会会议"⟩
theorem rule_84590a6880d3_31 (e : Evidence) :
    review check_84590a6880d3_31 e = .met ↔ fulfilled check_84590a6880d3_31 e :=
  met_iff check_84590a6880d3_31 e
example : tests check_84590a6880d3_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第六十六条（节选）　大会发言应当在会前向秘书处报名，并将发言的主要内容提交大会执行主席，
并列行为核对
-/
def check_84590a6880d3_66 : Rule := ⟨"大会发言", "在会前向秘书处报名", .none, "将发言的主要内容提交大会执行主席"⟩
theorem rule_84590a6880d3_66 (e : Evidence) :
    review check_84590a6880d3_66 e = .met ↔ fulfilled check_84590a6880d3_66 e :=
  met_iff check_84590a6880d3_66 e
example : tests check_84590a6880d3_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第十七条（节选）　政府定价机构制定、调整价格，应当开展市场价格、市场供求、社会承受能力调查分析，按照规定进行成本监审，核定定价成本，并向社会公开成本监审结论。
并列公开核对
-/
def check_6de1381e0511_17 : Rule := ⟨"政府定价机构制定、调整价格，", "开展市场价格、市场供求、社会承受能力调查分析，按照规定进行成本监审，核定定价成本", .audience "向社会", "公开成本监审结论"⟩
theorem rule_6de1381e0511_17 (e : Evidence) :
    review check_6de1381e0511_17 e = .met ↔ fulfilled check_6de1381e0511_17 e :=
  met_iff check_6de1381e0511_17 e
example : tests check_6de1381e0511_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第十三条（节选）　划定茶叶生态种植保护区，应当开展论证评估，并向社会公布。
并列公开核对
-/
def check_77bfe32ea24e_13 : Rule := ⟨"划定茶叶生态种植保护区，", "开展论证评估", .audience "向社会", "公布"⟩
theorem rule_77bfe32ea24e_13 (e : Evidence) :
    review check_77bfe32ea24e_13 e = .met ↔ fulfilled check_77bfe32ea24e_13 e :=
  met_iff check_77bfe32ea24e_13 e
example : tests check_77bfe32ea24e_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十九条（节选）　综合性公园、有条件的景区应当对公众晨练晚练活动免费开放，并公告开放时间。
并列行为核对
-/
def check_6b7b02789fb2_19 : Rule := ⟨"综合性公园、有条件的景区", "对公众晨练晚练活动免费开放", .none, "公告开放时间"⟩
theorem rule_6b7b02789fb2_19 (e : Evidence) :
    review check_6b7b02789fb2_19 e = .met ↔ fulfilled check_6b7b02789fb2_19 e :=
  met_iff check_6b7b02789fb2_19 e
example : tests check_6b7b02789fb2_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第十四条（节选）　新建公共文化设施后，原有场馆能够继续发挥作用的，应当作为公共文化设施予以保留并对公众开放。
并列行为核对
-/
def check_944564c8d6fe_14 : Rule := ⟨"新建公共文化设施后，原有场馆能够继续发挥作用的，", "作为公共文化设施予以保留", .none, "对公众开放"⟩
theorem rule_944564c8d6fe_14 (e : Evidence) :
    review check_944564c8d6fe_14 e = .met ↔ fulfilled check_944564c8d6fe_14 e :=
  met_iff check_944564c8d6fe_14 e
example : tests check_944564c8d6fe_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第二十八条（节选）　煤炭、钢材、水泥、矿石、砂石、商品车集散地以及货运站等场所的经营者、管理者，应当在货物装运场（站）安装符合标准的超限检测设备，对出场（站）货运车辆进行检测并建立货物装载台账，
并列行为核对
-/
def check_90ef4a6a5fc5_28 : Rule := ⟨"煤炭、钢材、水泥、矿石、砂石、商品车集散地以及货运站等场所的经营者、管理者，", "在货物装运场（站）安装符合标准的超限检测设备，对出场（站）货运车辆进行检测", .none, "建立货物装载台账"⟩
theorem rule_90ef4a6a5fc5_28 (e : Evidence) :
    review check_90ef4a6a5fc5_28 e = .met ↔ fulfilled check_90ef4a6a5fc5_28 e :=
  met_iff check_90ef4a6a5fc5_28 e
example : tests check_90ef4a6a5fc5_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第三十五条（节选）　公路管理机构、公路建设单位、收费公路经营管理者应当按照规定加强服务区、休息区、停车区、观景台等服务设施建设，并保持服务设施完好，
并列行为核对
-/
def check_90ef4a6a5fc5_35 : Rule := ⟨"公路管理机构、公路建设单位、收费公路经营管理者", "按照规定加强服务区、休息区、停车区、观景台等服务设施建设", .none, "保持服务设施完好"⟩
theorem rule_90ef4a6a5fc5_35 (e : Evidence) :
    review check_90ef4a6a5fc5_35 e = .met ↔ fulfilled check_90ef4a6a5fc5_35 e :=
  met_iff check_90ef4a6a5fc5_35 e
example : tests check_90ef4a6a5fc5_35 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二十一条（节选）　被审计对象应当配合审计组依法履行职责，按照要求及时提供相关资料，并对所提供资料的真实性和完整性负责。
并列行为核对
-/
def check_2db6416b9e89_21 : Rule := ⟨"被审计对象", "配合审计组依法履行职责，按照要求及时提供相关资料", .none, "对所提供资料的真实性和完整性负责"⟩
theorem rule_2db6416b9e89_21 (e : Evidence) :
    review check_2db6416b9e89_21 e = .met ↔ fulfilled check_2db6416b9e89_21 e :=
  met_iff check_2db6416b9e89_21 e
example : tests check_2db6416b9e89_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961498dbbc543d
原文节选
第三十四条（节选）　发现涉及农产品质量安全违法经营行为的，应当要求立即停止销售，依法采取删除、屏蔽、断开链接、终止交易和服务等必要的处置措施，并报告所在地市场监督管理部门。
并列行为核对
-/
def check_c543ab12af9d_34 : Rule := ⟨"发现涉及农产品质量安全违法经营行为的，", "要求立即停止销售，依法采取删除、屏蔽、断开链接、终止交易和服务等必要的处置措施", .none, "报告所在地市场监督管理部门"⟩
theorem rule_c543ab12af9d_34 (e : Evidence) :
    review check_c543ab12af9d_34 e = .met ↔ fulfilled check_c543ab12af9d_34 e :=
  met_iff check_c543ab12af9d_34 e
example : tests check_c543ab12af9d_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286dde682c25
原文节选
第二十四条（节选）　城镇体系规划、城市总体规划、镇总体规划组织编制机关，应当组织有关部门和专家按照国家规定对规划实施情况进行评估，听取公众意见，向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告，并附具征求意见的情况。
并列行为核对
-/
def check_8182a9dcd187_24 : Rule := ⟨"城镇体系规划、城市总体规划、镇总体规划组织编制机关，", "组织有关部门和专家按照国家规定对规划实施情况进行评估，听取公众意见，向本级人民代表大会常务委员会、镇人民代表大会和原审批机关提出评估报告", .none, "附具征求意见的情况"⟩
theorem rule_8182a9dcd187_24 (e : Evidence) :
    review check_8182a9dcd187_24 e = .met ↔ fulfilled check_8182a9dcd187_24 e :=
  met_iff check_8182a9dcd187_24 e
example : tests check_8182a9dcd187_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三十六条（节选）　物价主管部门制定和调整城镇供水价格时，应当实行供水单位成本公开和定价成本监审公开制度，依法组织听证，并向社会公布。
并列公开核对
-/
def check_8d89cff50cae_36 : Rule := ⟨"物价主管部门制定和调整城镇供水价格时，", "实行供水单位成本公开和定价成本监审公开制度，依法组织听证", .audience "向社会", "公布"⟩
theorem rule_8d89cff50cae_36 (e : Evidence) :
    review check_8d89cff50cae_36 e = .met ↔ fulfilled check_8d89cff50cae_36 e :=
  met_iff check_8d89cff50cae_36 e
example : tests check_8d89cff50cae_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第四十一条（节选）　储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车、铁路罐车等，应当按照国家、本省的规定和标准配套安装油气回收装置，并保持正常使用。
并列行为核对
-/
def check_5be3f7717b57_41 : Rule := ⟨"储油储气库、加油加气站、原油成品油码头、原油成品油运输船舶和油罐车、气罐车、铁路罐车等，", "按照国家、本省的规定和标准配套安装油气回收装置", .none, "保持正常使用"⟩
theorem rule_5be3f7717b57_41 (e : Evidence) :
    review check_5be3f7717b57_41 e = .met ↔ fulfilled check_5be3f7717b57_41 e :=
  met_iff check_5be3f7717b57_41 e
example : tests check_5be3f7717b57_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第六十五条（节选）　排放油烟、异味、废气的餐饮服务业、服装干洗业、机动车维修业等经营者应当安装油烟、废气等净化设施，保持正常使用，并建立清洗、维护台账，
并列行为核对
-/
def check_5be3f7717b57_65 : Rule := ⟨"排放油烟、异味、废气的餐饮服务业、服装干洗业、机动车维修业等经营者", "安装油烟、废气等净化设施，保持正常使用", .none, "建立清洗、维护台账"⟩
theorem rule_5be3f7717b57_65 (e : Evidence) :
    review check_5be3f7717b57_65 e = .met ↔ fulfilled check_5be3f7717b57_65 e :=
  met_iff check_5be3f7717b57_65 e
example : tests check_5be3f7717b57_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040db841f5289
原文节选
第十一条（节选）　编制天然林保护规划和实施方案，应当组织专家论证，并将依据和理由、保护范围、保护目标、保护措施、实施方法等内容进行公示，
并列行为核对
-/
def check_a4ed74d30762_11 : Rule := ⟨"编制天然林保护规划和实施方案，", "组织专家论证", .none, "将依据和理由、保护范围、保护目标、保护措施、实施方法等内容进行公示"⟩
theorem rule_a4ed74d30762_11 (e : Evidence) :
    review check_a4ed74d30762_11 e = .met ↔ fulfilled check_a4ed74d30762_11 e :=
  met_iff check_a4ed74d30762_11 e
example : tests check_a4ed74d30762_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040cf1be0516e
原文节选
第五十五条（节选）　承担安全评价、认证、检测、检验职责的机构应当具备国家规定的资质条件，建立并实施服务公开和报告公开制度，
并列行为核对
-/
def check_aada10e7d458_55 : Rule := ⟨"承担安全评价、认证、检测、检验职责的机构", "具备国家规定的资质条件，建立", .none, "实施服务公开和报告公开制度"⟩
theorem rule_aada10e7d458_55 (e : Evidence) :
    review check_aada10e7d458_55 e = .met ↔ fulfilled check_aada10e7d458_55 e :=
  met_iff check_aada10e7d458_55 e
example : tests check_aada10e7d458_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十一条（节选）　宗教团体、宗教院校、宗教活动场所依法开展放生活动，应当向农业农村部门报告放生的种类、数量、规格、时间和地点等事项，并接受监督检查。
并列行为核对
-/
def check_eb60720ae008_41 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所依法开展放生活动，", "向农业农村部门报告放生的种类、数量、规格、时间和地点等事项", .none, "接受监督检查"⟩
theorem rule_eb60720ae008_41 (e : Evidence) :
    review check_eb60720ae008_41 e = .met ↔ fulfilled check_eb60720ae008_41 e :=
  met_iff check_eb60720ae008_41 e
example : tests check_eb60720ae008_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十三条（节选）　单位应当实行内部会计监督，并接受依法实施的外部会计监督，
并列行为核对
-/
def check_b2205d435db5_13 : Rule := ⟨"单位", "实行内部会计监督", .none, "接受依法实施的外部会计监督"⟩
theorem rule_b2205d435db5_13 (e : Evidence) :
    review check_b2205d435db5_13 e = .met ↔ fulfilled check_b2205d435db5_13 e :=
  met_iff check_b2205d435db5_13 e
example : tests check_b2205d435db5_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第三十九条（节选）　有关机关、组织应当按照规定的时限办理并反馈交办机构，
并列行为核对
-/
def check_8ce4bcdbcd26_39 : Rule := ⟨"有关机关、组织", "按照规定的时限办理", .none, "反馈交办机构"⟩
theorem rule_8ce4bcdbcd26_39 (e : Evidence) :
    review check_8ce4bcdbcd26_39 e = .met ↔ fulfilled check_8ce4bcdbcd26_39 e :=
  met_iff check_8ce4bcdbcd26_39 e
example : tests check_8ce4bcdbcd26_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第四条（节选）　县级以上人民政府语言文字工作部门管理和监督本行政区域内的国家通用语言文字的使用，其他有关部门应当积极配合语言文字工作部门推广普通话和推行规范汉字，并按照职责分工做好相关监督管理工作。
并列行为核对
-/
def check_bedfb3cb109e_4 : Rule := ⟨"县级以上人民政府语言文字工作部门管理和监督本行政区域内的国家通用语言文字的使用，其他有关部门", "积极配合语言文字工作部门推广普通话和推行规范汉字", .none, "按照职责分工做好相关监督管理工作"⟩
theorem rule_bedfb3cb109e_4 (e : Evidence) :
    review check_bedfb3cb109e_4 e = .met ↔ fulfilled check_bedfb3cb109e_4 e :=
  met_iff check_bedfb3cb109e_4 e
example : tests check_bedfb3cb109e_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十一条（节选）　房地产开发项目经批准立项后，建设行政主管部门应当组织有关部门对项目的规划设计、开发期限、基础设施和配套公用设施建设、拆迁补偿安置等提出要求，并出具《房地产开发项目建设条件意见书》，
并列行为核对
-/
def check_fda55aeaff0f_11 : Rule := ⟨"房地产开发项目经批准立项后，建设行政主管部门", "组织有关部门对项目的规划设计、开发期限、基础设施和配套公用设施建设、拆迁补偿安置等提出要求", .none, "出具《房地产开发项目建设条件意见书》"⟩
theorem rule_fda55aeaff0f_11 (e : Evidence) :
    review check_fda55aeaff0f_11 e = .met ↔ fulfilled check_fda55aeaff0f_11 e :=
  met_iff check_fda55aeaff0f_11 e
example : tests check_fda55aeaff0f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十四条（节选）　开发企业在工程的开发建设中，必须加强质量管理，建立质量保证体系，保证工程的使用功能符合设计要求，并向用户提供使用、保养和维修说明。
并列行为核对
-/
def check_fda55aeaff0f_14 : Rule := ⟨"开发企业在工程的开发建设中，", "加强质量管理，建立质量保证体系，保证工程的使用功能符合设计要求", .none, "向用户提供使用、保养和维修说明"⟩
theorem rule_fda55aeaff0f_14 (e : Evidence) :
    review check_fda55aeaff0f_14 e = .met ↔ fulfilled check_fda55aeaff0f_14 e :=
  met_iff check_fda55aeaff0f_14 e
example : tests check_fda55aeaff0f_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2b016632a8
原文节选
第二十九条（节选）　企业、事业单位、社会组织发生停工、怠工事件，工会应当代表职工同企业、事业单位、社会组织协商，反映职工的意见和要求并提出解决意见，
并列行为核对
-/
def check_6d2ca807370c_29 : Rule := ⟨"企业、事业单位、社会组织发生停工、怠工事件，工会", "代表职工同企业、事业单位、社会组织协商，反映职工的意见和要求", .none, "提出解决意见"⟩
theorem rule_6d2ca807370c_29 (e : Evidence) :
    review check_6d2ca807370c_29 e = .met ↔ fulfilled check_6d2ca807370c_29 e :=
  met_iff check_6d2ca807370c_29 e
example : tests check_6d2ca807370c_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第二十八条（节选）　兴建安居工程应当优先解决教师住房并给予适当优惠。
并列行为核对
-/
def check_db3efb96d407_28 : Rule := ⟨"兴建安居工程", "优先解决教师住房", .none, "给予适当优惠"⟩
theorem rule_db3efb96d407_28 (e : Evidence) :
    review check_db3efb96d407_28 e = .met ↔ fulfilled check_db3efb96d407_28 e :=
  met_iff check_db3efb96d407_28 e
example : tests check_db3efb96d407_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第二十七条（节选）　从事婚检、遗传病诊断、产前诊断、结扎手术和终止妊娠手术的专业技术人员，必须参加卫生健康主管部门组织的专业知识培训和业务技术考核，经考核合格并按规定程序申报取得《母婴保健技术考核合格证书》。
并列行为核对
-/
def check_55aa4e3a1c75_27 : Rule := ⟨"从事婚检、遗传病诊断、产前诊断、结扎手术和终止妊娠手术的专业技术人员，", "参加卫生健康主管部门组织的专业知识培训和业务技术考核，经考核合格", .none, "按规定程序申报取得《母婴保健技术考核合格证书》"⟩
theorem rule_55aa4e3a1c75_27 (e : Evidence) :
    review check_55aa4e3a1c75_27 e = .met ↔ fulfilled check_55aa4e3a1c75_27 e :=
  met_iff check_55aa4e3a1c75_27 e
example : tests check_55aa4e3a1c75_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十二条（节选）　广播、电视、报刊、无线寻呼、声讯、互联网等公众媒体向社会传播气象预报和灾害性天气警报，必须使用气象主管机构所属的气象台站直接提供的适时气象信息并标明气象台站名称和发布时间。
并列行为核对
-/
def check_cb57d4479c58_12 : Rule := ⟨"广播、电视、报刊、无线寻呼、声讯、互联网等公众媒体向社会传播气象预报和灾害性天气警报，", "使用气象主管机构所属的气象台站直接提供的适时气象信息", .none, "标明气象台站名称和发布时间"⟩
theorem rule_cb57d4479c58_12 (e : Evidence) :
    review check_cb57d4479c58_12 e = .met ↔ fulfilled check_cb57d4479c58_12 e :=
  met_iff check_cb57d4479c58_12 e
example : tests check_cb57d4479c58_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十六条（节选）　水土保持补偿费应当专项用于水土流失的预防和治理，并接受财政和审计部门的监督。
并列行为核对
-/
def check_278d154d3bcf_16 : Rule := ⟨"水土保持补偿费", "专项用于水土流失的预防和治理", .none, "接受财政和审计部门的监督"⟩
theorem rule_278d154d3bcf_16 (e : Evidence) :
    review check_278d154d3bcf_16 e = .met ↔ fulfilled check_278d154d3bcf_16 e :=
  met_iff check_278d154d3bcf_16 e
example : tests check_278d154d3bcf_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第十六条（节选）　县级以上烟草专卖行政主管部门应当根据辖区内的人口数量、交通状况、经济发展水平、消费能力等因素，在举行听证后制定烟草制品零售点合理布局规划，报上一级烟草专卖行政主管部门备案并向社会公告。
并列公开核对
-/
def check_2ebef7767791_16 : Rule := ⟨"县级以上烟草专卖行政主管部门", "根据辖区内的人口数量、交通状况、经济发展水平、消费能力等因素，在举行听证后制定烟草制品零售点合理布局规划，报上一级烟草专卖行政主管部门备案", .audience "向社会", "公告"⟩
theorem rule_2ebef7767791_16 (e : Evidence) :
    review check_2ebef7767791_16 e = .met ↔ fulfilled check_2ebef7767791_16 e :=
  met_iff check_2ebef7767791_16 e
example : tests check_2ebef7767791_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第十六条（节选）　工程建设应当避开广播电视设施，并符合国家规定的保护要求。
并列行为核对
-/
def check_361ff688f952_16 : Rule := ⟨"工程建设", "避开广播电视设施", .none, "符合国家规定的保护要求"⟩
theorem rule_361ff688f952_16 (e : Evidence) :
    review check_361ff688f952_16 e = .met ↔ fulfilled check_361ff688f952_16 e :=
  met_iff check_361ff688f952_16 e
example : tests check_361ff688f952_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十条（节选）　利用有线、无线、卫星等方式从事广播电视节目传送服务，应当按照国家规定取得广播电视节目传送业务经营许可，并按照许可证载明的事项提供服务。
并列行为核对
-/
def check_361ff688f952_20 : Rule := ⟨"利用有线、无线、卫星等方式从事广播电视节目传送服务，", "按照国家规定取得广播电视节目传送业务经营许可", .none, "按照许可证载明的事项提供服务"⟩
theorem rule_361ff688f952_20 (e : Evidence) :
    review check_361ff688f952_20 e = .met ↔ fulfilled check_361ff688f952_20 e :=
  met_iff check_361ff688f952_20 e
example : tests check_361ff688f952_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第八条（节选）　从事建设工程活动的专业技术人员，应当依法取得相应的执业资格证书，并在其许可范围内从事专业技术工作。
并列行为核对
-/
def check_6f4ef5f0be3e_8 : Rule := ⟨"从事建设工程活动的专业技术人员，", "依法取得相应的执业资格证书", .none, "在其许可范围内从事专业技术工作"⟩
theorem rule_6f4ef5f0be3e_8 (e : Evidence) :
    review check_6f4ef5f0be3e_8 e = .met ↔ fulfilled check_6f4ef5f0be3e_8 e :=
  met_iff check_6f4ef5f0be3e_8 e
example : tests check_6f4ef5f0be3e_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十六条（节选）　建设单位应当向勘察、设计、施工单位提供施工现场及毗邻区域内供水、排水、供电、供气、供热、通信、广播电视等地下管线资料，地震、气象和水文观测资料，相邻建筑物和构筑物、地下工程的有关资料，并保证资料的真实、准确、完整。
并列行为核对
-/
def check_6f4ef5f0be3e_36 : Rule := ⟨"建设单位", "向勘察、设计、施工单位提供施工现场及毗邻区域内供水、排水、供电、供气、供热、通信、广播电视等地下管线资料，地震、气象和水文观测资料，相邻建筑物和构筑物、地下工程的有关资料", .none, "保证资料的真实、准确、完整"⟩
theorem rule_6f4ef5f0be3e_36 (e : Evidence) :
    review check_6f4ef5f0be3e_36 e = .met ↔ fulfilled check_6f4ef5f0be3e_36 e :=
  met_iff check_6f4ef5f0be3e_36 e
example : tests check_6f4ef5f0be3e_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第十六条（节选）　合作开展公开募捐应当依法签订书面协议，并向社会公开合作的有关信息。
并列公开核对
-/
def check_43035e93b678_16 : Rule := ⟨"合作开展公开募捐", "依法签订书面协议", .audience "向社会", "公开合作的有关信息"⟩
theorem rule_43035e93b678_16 (e : Evidence) :
    review check_43035e93b678_16 e = .met ↔ fulfilled check_43035e93b678_16 e :=
  met_iff check_43035e93b678_16 e
example : tests check_43035e93b678_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第三十六条（节选）　慈善组织应当按照开展慈善活动年度支出和管理费用的规定，科学设定内部薪酬分配机制，合理确定薪酬标准，并按照国家有关规定为其工作人员办理社会保险和缴纳住房公积金。
并列行为核对
-/
def check_43035e93b678_36 : Rule := ⟨"慈善组织", "按照开展慈善活动年度支出和管理费用的规定，科学设定内部薪酬分配机制，合理确定薪酬标准", .none, "按照国家有关规定为其工作人员办理社会保险和缴纳住房公积金"⟩
theorem rule_43035e93b678_36 (e : Evidence) :
    review check_43035e93b678_36 e = .met ↔ fulfilled check_43035e93b678_36 e :=
  met_iff check_43035e93b678_36 e
example : tests check_43035e93b678_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十一条（节选）　各级林业主管部门，应当组织有条件的森林经营单位建立林木良种基地，引进、选育和推广优良品种，并加强对植树造林的技术指导。
并列行为核对
-/
def check_f689939c800a_21 : Rule := ⟨"各级林业主管部门，", "组织有条件的森林经营单位建立林木良种基地，引进、选育和推广优良品种", .none, "加强对植树造林的技术指导"⟩
theorem rule_f689939c800a_21 (e : Evidence) :
    review check_f689939c800a_21 e = .met ↔ fulfilled check_f689939c800a_21 e :=
  met_iff check_f689939c800a_21 e
example : tests check_f689939c800a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第七条（节选）　林地使用者相互调换其林地使用权，双方必须签订协议，并按规定履行报批手续。
并列行为核对
-/
def check_c5379a1fe1a7_7 : Rule := ⟨"林地使用者相互调换其林地使用权，双方", "签订协议", .none, "按规定履行报批手续"⟩
theorem rule_c5379a1fe1a7_7 (e : Evidence) :
    review check_c5379a1fe1a7_7 e = .met ↔ fulfilled check_c5379a1fe1a7_7 e :=
  met_iff check_c5379a1fe1a7_7 e
example : tests check_c5379a1fe1a7_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ac95d9d35880
原文节选
第三十一条（节选）　档案馆应当设置专门的档案利用场所并配备相应的设施、设备，
并列行为核对
-/
def check_068a878dedaa_31 : Rule := ⟨"档案馆", "设置专门的档案利用场所", .none, "配备相应的设施、设备"⟩
theorem rule_068a878dedaa_31 (e : Evidence) :
    review check_068a878dedaa_31 e = .met ↔ fulfilled check_068a878dedaa_31 e :=
  met_iff check_068a878dedaa_31 e
example : tests check_068a878dedaa_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86e4096208f5
原文节选
第二十七条（节选）　国家机关办公建筑、大型公共建筑、省级以上建筑节能示范工程和绿色建筑示范工程、财政支持实施节能改造的建筑，应当对建筑的能源利用效率进行测评和标识，并按照国家有关规定将测评结果予以公布，
并列行为核对
-/
def check_eb0208c26ead_27 : Rule := ⟨"国家机关办公建筑、大型公共建筑、省级以上建筑节能示范工程和绿色建筑示范工程、财政支持实施节能改造的建筑，", "对建筑的能源利用效率进行测评和标识", .none, "按照国家有关规定将测评结果予以公布"⟩
theorem rule_eb0208c26ead_27 (e : Evidence) :
    review check_eb0208c26ead_27 e = .met ↔ fulfilled check_eb0208c26ead_27 e :=
  met_iff check_eb0208c26ead_27 e
example : tests check_eb0208c26ead_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第十九条（节选）　气象主管机构及其所属气象台（站）应当提高气象灾害预报、警报的准确性、时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测，及时向本级人民政府报告，并通报相关防灾减灾机构和部门，
并列行为核对
-/
def check_8d472559ef07_19 : Rule := ⟨"气象主管机构及其所属气象台（站）", "提高气象灾害预报、警报的准确性、时效性，做好灾害性、关键性、转折性天气预报、警报和灾害趋势预测，及时向本级人民政府报告", .none, "通报相关防灾减灾机构和部门"⟩
theorem rule_8d472559ef07_19 (e : Evidence) :
    review check_8d472559ef07_19 e = .met ↔ fulfilled check_8d472559ef07_19 e :=
  met_iff check_8d472559ef07_19 e
example : tests check_8d472559ef07_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十七条（节选）　养护作业时应当设置明显的作业标志，并采取有效措施，
并列行为核对
-/
def check_9e49b8e8a7f1_17 : Rule := ⟨"养护作业时", "设置明显的作业标志", .none, "采取有效措施"⟩
theorem rule_9e49b8e8a7f1_17 (e : Evidence) :
    review check_9e49b8e8a7f1_17 e = .met ↔ fulfilled check_9e49b8e8a7f1_17 e :=
  met_iff check_9e49b8e8a7f1_17 e
example : tests check_9e49b8e8a7f1_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十四条（节选）　汉江流域县级以上人民政府及其有关部门应当根据职责分工，按照岸线修复目标要求，制定并实施修复计划，
并列行为核对
-/
def check_c678db679fa1_44 : Rule := ⟨"汉江流域县级以上人民政府及其有关部门", "根据职责分工，按照岸线修复目标要求，制定", .none, "实施修复计划"⟩
theorem rule_c678db679fa1_44 (e : Evidence) :
    review check_c678db679fa1_44 e = .met ↔ fulfilled check_c678db679fa1_44 e :=
  met_iff check_c678db679fa1_44 e
example : tests check_c678db679fa1_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第四十七条（节选）　汉江流域水电站、水库等水利工程经营管理单位应当严格执行流域水量调度方案，合理安排下泄流量和时段，并接受有关水行政主管部门、流域管理机构的统一调度和监督检查。
并列行为核对
-/
def check_c678db679fa1_47 : Rule := ⟨"汉江流域水电站、水库等水利工程经营管理单位", "严格执行流域水量调度方案，合理安排下泄流量和时段", .none, "接受有关水行政主管部门、流域管理机构的统一调度和监督检查"⟩
theorem rule_c678db679fa1_47 (e : Evidence) :
    review check_c678db679fa1_47 e = .met ↔ fulfilled check_c678db679fa1_47 e :=
  met_iff check_c678db679fa1_47 e
example : tests check_c678db679fa1_47 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第四条（节选）　法律援助经费以及相关专项资金应当专款专用，经费使用情况接受财政、审计等部门的监督，并向社会公示。
并列公开核对
-/
def check_09bf010a5a0e_4 : Rule := ⟨"法律援助经费以及相关专项资金", "专款专用，经费使用情况接受财政、审计等部门的监督", .audience "向社会", "公示"⟩
theorem rule_09bf010a5a0e_4 (e : Evidence) :
    review check_09bf010a5a0e_4 e = .met ↔ fulfilled check_09bf010a5a0e_4 e :=
  met_iff check_09bf010a5a0e_4 e
example : tests check_09bf010a5a0e_4 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第二十七条（节选）　法律援助机构应当在收到指定辩护通知书等材料后及时指派法律服务人员，并在开庭3日前告知作出指定的人民法院。
并列行为核对
-/
def check_09bf010a5a0e_27 : Rule := ⟨"法律援助机构", "在收到指定辩护通知书等材料后及时指派法律服务人员", .none, "在开庭3日前告知作出指定的人民法院"⟩
theorem rule_09bf010a5a0e_27 (e : Evidence) :
    review check_09bf010a5a0e_27 e = .met ↔ fulfilled check_09bf010a5a0e_27 e :=
  met_iff check_09bf010a5a0e_27 e
example : tests check_09bf010a5a0e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十七条（节选）　经营者利用临时场地以会议、讲座、集中体验等方式依法开展宣传推销活动的，场地提供者应当核查、保存经营者的营业执照、地址、有效联系方式等信息，并向消费者提供信息查询服务。
并列行为核对
-/
def check_95bd2cc527c3_17 : Rule := ⟨"经营者利用临时场地以会议、讲座、集中体验等方式依法开展宣传推销活动的，场地提供者", "核查、保存经营者的营业执照、地址、有效联系方式等信息", .none, "向消费者提供信息查询服务"⟩
theorem rule_95bd2cc527c3_17 (e : Evidence) :
    review check_95bd2cc527c3_17 e = .met ↔ fulfilled check_95bd2cc527c3_17 e :=
  met_iff check_95bd2cc527c3_17 e
example : tests check_95bd2cc527c3_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第十四条（节选）　清江流域有关市（州）、县级人民政府应当按照水生态环境保护规划确定的水生态环境质量改善目标，依法编制限期达标规划、改善规划及其实施方案，并采取有效措施按期达标、改善生态环境质量。
并列行为核对
-/
def check_c29499afb362_14 : Rule := ⟨"清江流域有关市（州）、县级人民政府", "按照水生态环境保护规划确定的水生态环境质量改善目标，依法编制限期达标规划、改善规划及其实施方案", .none, "采取有效措施按期达标、改善生态环境质量"⟩
theorem rule_c29499afb362_14 (e : Evidence) :
    review check_c29499afb362_14 e = .met ↔ fulfilled check_c29499afb362_14 e :=
  met_iff check_c29499afb362_14 e
example : tests check_c29499afb362_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d5527c45de
原文节选
第十二条（节选）　开发建设单位在规划建设时应当会同燃气经营企业确定供气的种类、方式和时间等，并按照国家和省的规定预留燃气设施安装位置，
并列行为核对
-/
def check_1b1bd60fbc4c_12 : Rule := ⟨"开发建设单位在规划建设时", "会同燃气经营企业确定供气的种类、方式和时间等", .none, "按照国家和省的规定预留燃气设施安装位置"⟩
theorem rule_1b1bd60fbc4c_12 (e : Evidence) :
    review check_1b1bd60fbc4c_12 e = .met ↔ fulfilled check_1b1bd60fbc4c_12 e :=
  met_iff check_1b1bd60fbc4c_12 e
example : tests check_1b1bd60fbc4c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第十三条（节选）　更换电梯主要部件以及安全保护装置的，应当明确质量保证期限，出具保修凭证并做好更换记录。
并列行为核对
-/
def check_12ea15f0c5c4_13 : Rule := ⟨"更换电梯主要部件以及安全保护装置的，", "明确质量保证期限，出具保修凭证", .none, "做好更换记录"⟩
theorem rule_12ea15f0c5c4_13 (e : Evidence) :
    review check_12ea15f0c5c4_13 e = .met ↔ fulfilled check_12ea15f0c5c4_13 e :=
  met_iff check_12ea15f0c5c4_13 e
example : tests check_12ea15f0c5c4_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第十三条（节选）　省和天门市人民政府及有关部门接到举报后应当依法处理，并保护举报人合法权益。
并列行为核对
-/
def check_a11a0060db5d_13 : Rule := ⟨"省和天门市人民政府及有关部门接到举报后", "依法处理", .none, "保护举报人合法权益"⟩
theorem rule_a11a0060db5d_13 (e : Evidence) :
    review check_a11a0060db5d_13 e = .met ↔ fulfilled check_a11a0060db5d_13 e :=
  met_iff check_a11a0060db5d_13 e
example : tests check_a11a0060db5d_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第二十三条（节选）　科协经费以及学术交流、科普等事业基金，应当严格按照国家有关规定管理，并接受政府有关部门的审计和监督。
并列行为核对
-/
def check_bdaaecb9f166_23 : Rule := ⟨"科协经费以及学术交流、科普等事业基金，", "严格按照国家有关规定管理", .none, "接受政府有关部门的审计和监督"⟩
theorem rule_bdaaecb9f166_23 (e : Evidence) :
    review check_bdaaecb9f166_23 e = .met ↔ fulfilled check_bdaaecb9f166_23 e :=
  met_iff check_bdaaecb9f166_23 e
example : tests check_bdaaecb9f166_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第二十一条（节选）　房地产开发企业在本省行政区域内销售商品房，应当向购买人明示绿色建筑等级和主要技术指标等相关信息，在房屋买卖合同、质量保证书和使用说明书中载明，并对其真实性、准确性负责。
并列行为核对
-/
def check_eae75f59858a_21 : Rule := ⟨"房地产开发企业在本省行政区域内销售商品房，", "向购买人明示绿色建筑等级和主要技术指标等相关信息，在房屋买卖合同、质量保证书和使用说明书中载明", .none, "对其真实性、准确性负责"⟩
theorem rule_eae75f59858a_21 (e : Evidence) :
    review check_eae75f59858a_21 e = .met ↔ fulfilled check_eae75f59858a_21 e :=
  met_iff check_eae75f59858a_21 e
example : tests check_eae75f59858a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第四十三条（节选）　对新闻媒体反映的问题，有关机关应当认真调查、核实，并依法及时作出处理。
并列依据核对
-/
def check_5c25e84629db_43 : Rule := ⟨"对新闻媒体反映的问题，有关机关", "认真调查、核实", .legalBasis "依法", "及时作出处理"⟩
theorem rule_5c25e84629db_43 (e : Evidence) :
    review check_5c25e84629db_43 e = .met ↔ fulfilled check_5c25e84629db_43 e :=
  met_iff check_5c25e84629db_43 e
example : tests check_5c25e84629db_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c152018161265ffb0342
原文节选
第二十八条（节选）　快递运单应当在显著位置注明企业赔偿责任等影响用户权益的内容，并符合法律有关格式条款的规定。
并列行为核对
-/
def check_2c9507505cfe_28 : Rule := ⟨"快递运单", "在显著位置注明企业赔偿责任等影响用户权益的内容", .none, "符合法律有关格式条款的规定"⟩
theorem rule_2c9507505cfe_28 (e : Evidence) :
    review check_2c9507505cfe_28 e = .met ↔ fulfilled check_2c9507505cfe_28 e :=
  met_iff check_2c9507505cfe_28 e
example : tests check_2c9507505cfe_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《湖北省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dbe0b57e91
原文节选
第四十五条（节选）　铁路沿线县级以上人民政府应当将铁路突发事件应对工作纳入本级人民政府突发事件应急预案，并依法与铁路运输企业建立铁路沿线突发事件监测、预警、应急响应等机制，
并列依据核对
-/
def check_de1fa597a792_45 : Rule := ⟨"铁路沿线县级以上人民政府", "将铁路突发事件应对工作纳入本级人民政府突发事件应急预案", .legalBasis "依法", "与铁路运输企业建立铁路沿线突发事件监测、预警、应急响应等机制"⟩
theorem rule_de1fa597a792_45 (e : Evidence) :
    review check_de1fa597a792_45 e = .met ↔ fulfilled check_de1fa597a792_45 e :=
  met_iff check_de1fa597a792_45 e
example : tests check_de1fa597a792_45 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第二十七条（节选）　集体协商双方应当在举行协商会议的五日前，将拟定的协商事项和参加协商的代表名单通知对方，并按照对方要求提供与集体协商有关的真实情况和资料。
并列行为核对
-/
def check_a22c73038ed0_27 : Rule := ⟨"集体协商双方", "在举行协商会议的五日前，将拟定的协商事项和参加协商的代表名单通知对方", .none, "按照对方要求提供与集体协商有关的真实情况和资料"⟩
theorem rule_a22c73038ed0_27 (e : Evidence) :
    review check_a22c73038ed0_27 e = .met ↔ fulfilled check_a22c73038ed0_27 e :=
  met_iff check_a22c73038ed0_27 e
example : tests check_a22c73038ed0_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十六条（节选）　按照神农架国家公园规划，需要进行生态移民搬迁的，国家公园管理机构应当组织制定生态移民搬迁方案，明确住房、土地、就业、产业发展、社会保障、生态保护补偿等事项，经专家论证，并征求相关乡镇人民政府、村（居）民委员会和移民的意见，
并列行为核对
-/
def check_c51764d30e3d_36 : Rule := ⟨"按照神农架国家公园规划，需要进行生态移民搬迁的，国家公园管理机构", "组织制定生态移民搬迁方案，明确住房、土地、就业、产业发展、社会保障、生态保护补偿等事项，经专家论证", .none, "征求相关乡镇人民政府、村（居）民委员会和移民的意见"⟩
theorem rule_c51764d30e3d_36 (e : Evidence) :
    review check_c51764d30e3d_36 e = .met ↔ fulfilled check_c51764d30e3d_36 e :=
  met_iff check_c51764d30e3d_36 e
example : tests check_c51764d30e3d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
