import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第三十六条（节选）　依法修改修建性详细规划或者建设项目规划设计方案，应当按照下列程序进行：（一）建设单位或者个人向县级以上人民政府管理城乡规划工作的部门提出书面申请并说明变更的理由;（二）县级以上人民政府管理城乡规划工作的部门应当组织专家对调整的必要性和规划方案的合理性进行论证;（三）在媒体上进行公示，采用多种形式征求利害关系人的意见，必要时应当组织听证;（四）经专家论证、征求利害关系人的意见后，县级以上人民政府管理城乡规划工作的部门应当依法提出修改建议并附论证、公示、听证等相关材料报原审批机关批准;（五）经批准后应当重新核发建设工程规划许可证，并修正建筑红线图、建筑设计平面图等规划材料。
按项核对办理要求
-/
def check_2022ca70e534_36 : Rule :=
  ⟨"依法修改修建性详细规划或者建设项目规划设计方案，应当按照下列程序进行：", .duty, ["建设单位或者个人向县级以上人民政府管理城乡规划工作的部门提出书面申请并说明变更的理由", "县级以上人民政府管理城乡规划工作的部门应当组织专家对调整的必要性和规划方案的合理性进行论证", "在媒体上进行公示，采用多种形式征求利害关系人的意见，必要时应当组织听证", "经专家论证、征求利害关系人的意见后，县级以上人民政府管理城乡规划工作的部门应当依法提出修改建议并附论证、公示、听证等相关材料报原审批机关批准", "经批准后应当重新核发建设工程规划许可证，并修正建筑红线图、建筑设计平面图等规划材料"]⟩
theorem rule_2022ca70e534_36 (i : Nat) (e : Evidence) :
    review check_2022ca70e534_36 i e = positive check_2022ca70e534_36.mode ↔
    e.scope check_2022ca70e534_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2022ca70e534_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2022ca70e534_36 i e
example : tests check_2022ca70e534_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第三条（节选）　多元化解纠纷应当坚持党委领导、政府负责、司法推动、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：（一）遵守法律、法规和国家政策，尊重公序良俗；（二）当事人自愿进行调解；（三）公平公正，便民高效，诚实守信；（四）源头预防与多元化解相结合；（五）属地管理与谁主管谁负责相结合，多方协调联动。
按项核对办理要求
-/
def check_8818c79ee13a_3 : Rule :=
  ⟨"多元化解纠纷应当坚持党委领导、政府负责、司法推动、民主协商、社会协同、公众参与、法治保障、科技支撑，并遵循下列原则：", .duty, ["遵守法律、法规和国家政策，尊重公序良俗", "当事人自愿进行调解", "公平公正，便民高效，诚实守信", "源头预防与多元化解相结合", "属地管理与谁主管谁负责相结合，多方协调联动"]⟩
theorem rule_8818c79ee13a_3 (i : Nat) (e : Evidence) :
    review check_8818c79ee13a_3 i e = positive check_8818c79ee13a_3.mode ↔
    e.scope check_8818c79ee13a_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8818c79ee13a_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8818c79ee13a_3 i e
example : tests check_8818c79ee13a_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文节选
第十三条（节选）　县级以上人民政府发展改革主管部门应当会同同级住房城乡建设、自然资源和规划部门，组织相关部门、专家对下列建设项目的海绵城市初步设计方案进行论证：（一）国家、省、市、县级重点建设项目；（二）影响重大的河、湖、渠、公园、绿地等建设项目；（三）对原有自然生态、地形地貌影响较大的建设项目；（四）占地面积超过3公顷的建设项目；（五）法律、法规规定的其他项目。
按项核对办理要求
-/
def check_fa3347508eea_13 : Rule :=
  ⟨"县级以上人民政府发展改革主管部门应当会同同级住房城乡建设、自然资源和规划部门，组织相关部门、专家对下列建设项目的海绵城市初步设计方案进行论证：", .duty, ["国家、省、市、县级重点建设项目", "影响重大的河、湖、渠、公园、绿地等建设项目", "对原有自然生态、地形地貌影响较大的建设项目", "占地面积超过3公顷的建设项目", "法律、法规规定的其他项目"]⟩
theorem rule_fa3347508eea_13 (i : Nat) (e : Evidence) :
    review check_fa3347508eea_13 i e = positive check_fa3347508eea_13.mode ↔
    e.scope check_fa3347508eea_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa3347508eea_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa3347508eea_13 i e
example : tests check_fa3347508eea_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第二十三条（节选）　物业管理委员会作为临时机构，依照下列情形履行职责：（一）未成立业主大会的，组织业主共同决定本条例第十八条规定的事项，根据业主的共同决定履行物业管理相关职责，并协助推动成立业主大会、选举产生业主委员会；（二）已成立业主大会但尚未选举产生业主委员会的，根据业主大会的授权临时代行业主委员会部分职责，并协助推动选举产生业主委员会。
按项核对办理规定
-/
def check_b1a783e046e3_23 : Rule :=
  ⟨"物业管理委员会作为临时机构，依照下列情形履行职责：", .standard, ["未成立业主大会的，组织业主共同决定本条例第十八条规定的事项，根据业主的共同决定履行物业管理相关职责，并协助推动成立业主大会、选举产生业主委员会", "已成立业主大会但尚未选举产生业主委员会的，根据业主大会的授权临时代行业主委员会部分职责，并协助推动选举产生业主委员会"]⟩
theorem rule_b1a783e046e3_23 (i : Nat) (e : Evidence) :
    review check_b1a783e046e3_23 i e = positive check_b1a783e046e3_23.mode ↔
    e.scope check_b1a783e046e3_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1a783e046e3_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1a783e046e3_23 i e
example : tests check_b1a783e046e3_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第二十五条（节选）　建设单位应当在县级以上人民政府住房城乡建设主管部门、街道办事处或者乡镇人民政府的监督下，向前期物业服务人移交下列资料：（一）竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，绿化工程竣工图等竣工验收资料；（二）设施设备的安装、使用和维护保养等技术资料；（三）物业质量保修文件和物业使用说明文件；（四）建筑物、构筑物及其配套设施设备和相关场地清单；（五）法律、法规规定和物业管理必需的其他资料。
按项核对办理要求
-/
def check_b1a783e046e3_25 : Rule :=
  ⟨"建设单位应当在县级以上人民政府住房城乡建设主管部门、街道办事处或者乡镇人民政府的监督下，向前期物业服务人移交下列资料：", .duty, ["竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图，绿化工程竣工图等竣工验收资料", "设施设备的安装、使用和维护保养等技术资料", "物业质量保修文件和物业使用说明文件", "建筑物、构筑物及其配套设施设备和相关场地清单", "法律、法规规定和物业管理必需的其他资料"]⟩
theorem rule_b1a783e046e3_25 (i : Nat) (e : Evidence) :
    review check_b1a783e046e3_25 i e = positive check_b1a783e046e3_25.mode ↔
    e.scope check_b1a783e046e3_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1a783e046e3_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1a783e046e3_25 i e
example : tests check_b1a783e046e3_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十九条（节选）　在风景名胜区内进行下列活动，应当经管委会审核同意，并按照规定办理有关审批手续：（一）设置农贸市场，从事交通运输、餐饮、住宿等经营活动；（二）举办大型游乐、文体、演出、会展、训练、竞赛等活动；（三）摄制电影、电视、宣传片等；（四）设置、张贴商业广告；（五）野营、探险等活动；（六）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_8682d7e20e7c_29 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经管委会审核同意，并按照规定办理有关审批手续：", .duty, ["设置农贸市场，从事交通运输、餐饮、住宿等经营活动", "举办大型游乐、文体、演出、会展、训练、竞赛等活动", "摄制电影、电视、宣传片等", "设置、张贴商业广告", "野营、探险等活动", "其他影响生态和景观的活动"]⟩
theorem rule_8682d7e20e7c_29 (i : Nat) (e : Evidence) :
    review check_8682d7e20e7c_29 i e = positive check_8682d7e20e7c_29.mode ↔
    e.scope check_8682d7e20e7c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8682d7e20e7c_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8682d7e20e7c_29 i e
example : tests check_8682d7e20e7c_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《毕节市织金古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
原文节选
第二十七条（节选）　鼓励和引导单位和个人在织金古城内依法从事以下活动：（一）开办博物馆、图书馆、美术馆、纪念馆、乡愁馆、非物质文化遗产展示馆；（二）兴办文化创意产业；（三）经营民俗客栈、特色餐馆，发展旅游服务业；（四）研究开发具有地方特色的饮食文化；（五）制作和经营织金石雕、砂陶、苗绣、蜡染等非物质文化遗产产品及其他特色旅游商品；（六）组织织金傩戏、文琴戏、苗族喊歌和苗族跳花节等传统文艺和民俗表演；（七）其他有利于织金古城保护和历史文化传承、传播的活动。
按项核对政策支持
-/
def check_3ce9f09745cc_27 : Rule :=
  ⟨"鼓励和引导单位和个人在织金古城内依法从事以下活动：", .support, ["开办博物馆、图书馆、美术馆、纪念馆、乡愁馆、非物质文化遗产展示馆", "兴办文化创意产业", "经营民俗客栈、特色餐馆，发展旅游服务业", "研究开发具有地方特色的饮食文化", "制作和经营织金石雕、砂陶、苗绣、蜡染等非物质文化遗产产品及其他特色旅游商品", "组织织金傩戏、文琴戏、苗族喊歌和苗族跳花节等传统文艺和民俗表演", "其他有利于织金古城保护和历史文化传承、传播的活动"]⟩
theorem rule_3ce9f09745cc_27 (i : Nat) (e : Evidence) :
    review check_3ce9f09745cc_27 i e = positive check_3ce9f09745cc_27.mode ↔
    e.scope check_3ce9f09745cc_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ce9f09745cc_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3ce9f09745cc_27 i e
example : tests check_3ce9f09745cc_27 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
