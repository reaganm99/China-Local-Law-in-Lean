import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第四条（节选）　市场监管、公安、住房城乡建设、国资、交通运输、财政、农业农村、通信、金融监管等有关部门应当分工负责，相互配合，共同维护市场经济秩序。
明示主体的整句履行义务
-/
def check_a9fce0a19e17_4 : Rule :=
  ⟨"市场监管、公安、住房城乡建设、国资、交通运输、财政、农业农村、通信、金融监管等有关部门", "市场监管、公安、住房城乡建设、国资、交通运输、财政、农业农村、通信、金融监管等有关部门", "", "分工负责，相互配合，共同维护市场经济秩序", .duty⟩
theorem rule_a9fce0a19e17_4 (e : Evidence) :
    review check_a9fce0a19e17_4 e = outcome check_a9fce0a19e17_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9fce0a19e17_4.context = .yes ∧ e.party check_a9fce0a19e17_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9fce0a19e17_4.action = .yes ∧ qualification check_a9fce0a19e17_4 e = .yes :=
  review_iff check_a9fce0a19e17_4 e
example : tests check_a9fce0a19e17_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第四十条（节选）　大中专院校、科研院所、医疗机构应当为贫困地区培养人才，组织和支持技术人员到贫困地区服务。
明示主体的整句履行义务
-/
def check_fbfe4831ebdb_40 : Rule :=
  ⟨"大中专院校、科研院所、医疗机构", "大中专院校、科研院所、医疗机构", "", "为贫困地区培养人才，组织和支持技术人员到贫困地区服务", .duty⟩
theorem rule_fbfe4831ebdb_40 (e : Evidence) :
    review check_fbfe4831ebdb_40 e = outcome check_fbfe4831ebdb_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbfe4831ebdb_40.context = .yes ∧ e.party check_fbfe4831ebdb_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbfe4831ebdb_40.action = .yes ∧ qualification check_fbfe4831ebdb_40 e = .yes :=
  review_iff check_fbfe4831ebdb_40 e
example : tests check_fbfe4831ebdb_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省工伤保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6862b157e
原文节选
第十五条（节选）　市、州人民政府社会保险经办机构应当择优选择医疗机构、职业康复机构、辅助器具配置机构，并在平等协商的基础上签订服务协议，及时向社会公布签订服务协议的医疗机构、职业康复机构、辅助器具配置机构名单。
明示主体的整句履行义务
-/
def check_7494040a8b7c_15 : Rule :=
  ⟨"市、州人民政府社会保险经办机构", "市、州人民政府社会保险经办机构", "", "择优选择医疗机构、职业康复机构、辅助器具配置机构，并在平等协商的基础上签订服务协议，及时向社会公布签订服务协议的医疗机构、职业康复机构、辅助器具配置机构名单", .duty⟩
theorem rule_7494040a8b7c_15 (e : Evidence) :
    review check_7494040a8b7c_15 e = outcome check_7494040a8b7c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7494040a8b7c_15.context = .yes ∧ e.party check_7494040a8b7c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7494040a8b7c_15.action = .yes ∧ qualification check_7494040a8b7c_15 e = .yes :=
  review_iff check_7494040a8b7c_15 e
example : tests check_7494040a8b7c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第二十二条（节选）　机场所在地县级以上人民政府、机场运营主体应当履行机场地区的医疗急救职责，按照国家有关标准，设置急救中心或者急救站，并配备医疗急救设施和必要的人员。
明示主体的整句履行义务
-/
def check_c16980c9bd82_22 : Rule :=
  ⟨"机场所在地县级以上人民政府、机场运营主体", "机场所在地县级以上人民政府、机场运营主体", "", "履行机场地区的医疗急救职责，按照国家有关标准，设置急救中心或者急救站，并配备医疗急救设施和必要的人员", .duty⟩
theorem rule_c16980c9bd82_22 (e : Evidence) :
    review check_c16980c9bd82_22 e = outcome check_c16980c9bd82_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c16980c9bd82_22.context = .yes ∧ e.party check_c16980c9bd82_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c16980c9bd82_22.action = .yes ∧ qualification check_c16980c9bd82_22 e = .yes :=
  review_iff check_c16980c9bd82_22 e
example : tests check_c16980c9bd82_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第八条（节选）　公安机关、人民检察院、人民法院、司法行政部门应当由专门机构或者经过专业培训、熟悉未成年人身心特点的专门人员负责预防未成年人犯罪工作，建立健全未成年人案件办理人才储备和培养机制。
明示主体的整句履行义务
-/
def check_6cdc7d1cd61b_8 : Rule :=
  ⟨"公安机关、人民检察院、人民法院、司法行政部门", "公安机关、人民检察院、人民法院、司法行政部门", "", "由专门机构或者经过专业培训、熟悉未成年人身心特点的专门人员负责预防未成年人犯罪工作，建立健全未成年人案件办理人才储备和培养机制", .duty⟩
theorem rule_6cdc7d1cd61b_8 (e : Evidence) :
    review check_6cdc7d1cd61b_8 e = outcome check_6cdc7d1cd61b_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_6cdc7d1cd61b_8.context = .yes ∧ e.party check_6cdc7d1cd61b_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6cdc7d1cd61b_8.action = .yes ∧ qualification check_6cdc7d1cd61b_8 e = .yes :=
  review_iff check_6cdc7d1cd61b_8 e
example : tests check_6cdc7d1cd61b_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
