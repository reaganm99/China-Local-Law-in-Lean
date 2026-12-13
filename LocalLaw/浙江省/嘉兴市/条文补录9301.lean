import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第三十条（节选）　共有收益可以按照业主大会的决定用于补充专项维修资金或者用于以下支出：（一）共用部位、共用设施设备的维修、更新、改造；（二）业主委员会工作经费；（三）业主委员会部分成员津贴；（四）审计费用；（五）物业管理的其他需要。
按项核对可选方式
-/
def check_1a4ffbbdf7ea_30 : Rule :=
  ⟨"共有收益可以按照业主大会的决定用于补充专项维修资金或者用于以下支出：", .option, ["共用部位、共用设施设备的维修、更新、改造", "业主委员会工作经费", "业主委员会部分成员津贴", "审计费用", "物业管理的其他需要"]⟩
theorem rule_1a4ffbbdf7ea_30 (i : Nat) (e : Evidence) :
    review check_1a4ffbbdf7ea_30 i e = positive check_1a4ffbbdf7ea_30.mode ↔
    e.scope check_1a4ffbbdf7ea_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1a4ffbbdf7ea_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1a4ffbbdf7ea_30 i e
example : tests check_1a4ffbbdf7ea_30 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《嘉兴市全民健身服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881e4f3ff04ff8
原文节选
第二十三条（节选）　监督评估按照下列规定开展：（一）市、县（市、区）人民政府应当组织有关部门定期对全民健身实施计划落实情况进行评估，并将评估结果向社会公布；（二）体育主管部门应当会同财政部门，每年对公共体育设施免费或者低收费开放、开放时间、举办体育活动数量、服务人次、服务对象满意度等情况进行评估，根据评估结果确定经费补助；（三）教育主管部门应当会同体育、财政等部门，每年组织对学校体育设施面向公众开放时间、服务人次、服务对象满意度等情况进行评估，根据评估结果确定经费补助。
按项核对办理规定
-/
def check_fa5b38d0eb39_23 : Rule :=
  ⟨"监督评估按照下列规定开展：", .standard, ["市、县（市、区）人民政府应当组织有关部门定期对全民健身实施计划落实情况进行评估，并将评估结果向社会公布", "体育主管部门应当会同财政部门，每年对公共体育设施免费或者低收费开放、开放时间、举办体育活动数量、服务人次、服务对象满意度等情况进行评估，根据评估结果确定经费补助", "教育主管部门应当会同体育、财政等部门，每年组织对学校体育设施面向公众开放时间、服务人次、服务对象满意度等情况进行评估，根据评估结果确定经费补助"]⟩
theorem rule_fa5b38d0eb39_23 (i : Nat) (e : Evidence) :
    review check_fa5b38d0eb39_23 i e = positive check_fa5b38d0eb39_23.mode ↔
    e.scope check_fa5b38d0eb39_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa5b38d0eb39_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fa5b38d0eb39_23 i e
example : tests check_fa5b38d0eb39_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《嘉兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905dfe16f35b58
原文节选
第三十七条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：（一）就地方性法规草案或者草案修改稿征求有关代表的意见；（二）按照代表分专业有重点参与立法工作机制的要求，可以邀请有关代表全程参与立法调研，听取代表意见；（三）必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_75f964af02f9_37 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用：", .duty, ["就地方性法规草案或者草案修改稿征求有关代表的意见", "按照代表分专业有重点参与立法工作机制的要求，可以邀请有关代表全程参与立法调研，听取代表意见", "必要时，组织有关代表赴基层立法联系点、代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_75f964af02f9_37 (i : Nat) (e : Evidence) :
    review check_75f964af02f9_37 i e = positive check_75f964af02f9_37.mode ↔
    e.scope check_75f964af02f9_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_75f964af02f9_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_75f964af02f9_37 i e
example : tests check_75f964af02f9_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《嘉兴市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d530651c26381
原文节选
第十五条（节选）　镇人民政府、街道办事处应当在村（居）民主要活动场所或者其他显著位置公布以下信息：（一）网格名称及其区域范围；（二）网格长、专职网格员等网格化服务管理人员的姓名和联系方式；（三）网格化服务管理工作监督举报电话；（四）其他应当公布的信息。
按项核对办理要求
-/
def check_e11cdba5adc5_15 : Rule :=
  ⟨"镇人民政府、街道办事处应当在村（居）民主要活动场所或者其他显著位置公布以下信息：", .duty, ["网格名称及其区域范围", "网格长、专职网格员等网格化服务管理人员的姓名和联系方式", "网格化服务管理工作监督举报电话", "其他应当公布的信息"]⟩
theorem rule_e11cdba5adc5_15 (i : Nat) (e : Evidence) :
    review check_e11cdba5adc5_15 i e = positive check_e11cdba5adc5_15.mode ↔
    e.scope check_e11cdba5adc5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e11cdba5adc5_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e11cdba5adc5_15 i e
example : tests check_e11cdba5adc5_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第十三条（节选）　绿化管理人按照下列规定确定：（一）公共绿地，建设主管部门为管理人；（二）机关、企事业等单位附属绿地，单位为管理人；（三）居住区绿地，业主为管理人，委托物业服务人的，物业服务人为管理人；（四）其他绿地，其管理人按照国家有关规定确定。
按项核对办理规定
-/
def check_410af4dcbffe_13 : Rule :=
  ⟨"绿化管理人按照下列规定确定：", .standard, ["公共绿地，建设主管部门为管理人", "机关、企事业等单位附属绿地，单位为管理人", "居住区绿地，业主为管理人，委托物业服务人的，物业服务人为管理人", "其他绿地，其管理人按照国家有关规定确定"]⟩
theorem rule_410af4dcbffe_13 (i : Nat) (e : Evidence) :
    review check_410af4dcbffe_13 i e = positive check_410af4dcbffe_13.mode ↔
    e.scope check_410af4dcbffe_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_410af4dcbffe_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_410af4dcbffe_13 i e
example : tests check_410af4dcbffe_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《嘉兴市西塘古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a5f29f7f74787
原文节选
第十七条（节选）　鼓励单位和个人在西塘古镇保护范围内通过出资、捐资、捐赠、设立基金、提供技术服务等方式开展下列活动：（一）设立博物馆、展览馆、美术馆、图书馆；（二）开设民俗、传统工艺等非遗展示传习场所；（三）开展地方传统文化研究；（四）建立学生教育实践基地；（五）举办传统艺术、民俗表演等活动；（六）开办传统手工作坊，制作、展示、经营民间工艺品；（七）其他有利于古镇保护和历史文化传承的活动。
按项核对政策支持
-/
def check_91d68ef1e1d6_17 : Rule :=
  ⟨"鼓励单位和个人在西塘古镇保护范围内通过出资、捐资、捐赠、设立基金、提供技术服务等方式开展下列活动：", .support, ["设立博物馆、展览馆、美术馆、图书馆", "开设民俗、传统工艺等非遗展示传习场所", "开展地方传统文化研究", "建立学生教育实践基地", "举办传统艺术、民俗表演等活动", "开办传统手工作坊，制作、展示、经营民间工艺品", "其他有利于古镇保护和历史文化传承的活动"]⟩
theorem rule_91d68ef1e1d6_17 (i : Nat) (e : Evidence) :
    review check_91d68ef1e1d6_17 i e = positive check_91d68ef1e1d6_17.mode ↔
    e.scope check_91d68ef1e1d6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91d68ef1e1d6_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_91d68ef1e1d6_17 i e
example : tests check_91d68ef1e1d6_17 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
