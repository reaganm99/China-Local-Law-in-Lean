import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第三十条（节选）　蚕种生产经营者有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收蚕种和违法所得；违法所得在五万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足五万元的，并处五千元以上五万元以下罚款：（一）违反本条例第七条第三款规定，生产、经营和推广未经审定或者审定未通过的蚕品种的；（二）违反本条例第八条第二款规定，生产、经营和推广未经区域适应性试养或者区域适应性试养确认未通过的蚕品种的；
按引导语核对前两项的归属
-/
def check_8917d8171631_30 : Rule :=
  ⟨"蚕种生产经营者有下列行为之一的，由县级以上人民政府农业农村主管部门责令停止违法行为，没收蚕种和违法所得；违法所得在五万元以上的，并处违法所得一倍以上三倍以下罚款；没有违法所得或者违法所得不足五万元的，并处五千元以上五万元以下罚款", .member, "违反本条例第七条第三款规定，生产、经营和推广未经审定或者审定未通过的蚕品种的", "违反本条例第八条第二款规定，生产、经营和推广未经区域适应性试养或者区域适应性试养确认未通过的蚕品种的"⟩
theorem rule_8917d8171631_30 (e : Evidence) (i : Position) :
    review check_8917d8171631_30 e i = .listed ↔
    e.applies check_8917d8171631_30 i (words check_8917d8171631_30 i) = .yes ∧
    e.fact check_8917d8171631_30 i (words check_8917d8171631_30 i) = .yes :=
  positive_iff check_8917d8171631_30 e i
example : tests check_8917d8171631_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十条（节选）　在边境管理区禁止下列行为：（一）损毁、拆除或者移动界标、界线标志物；（二）在边界通视道内进行耕种、挖掘、设施修建、矿产资源勘探开采或者其他可能影响到边界线的活动；
按引导语核对前两项禁止事项
-/
def check_a3235f4120e7_20 : Rule :=
  ⟨"在边境管理区禁止下列行为", .ban, "损毁、拆除或者移动界标、界线标志物", "在边界通视道内进行耕种、挖掘、设施修建、矿产资源勘探开采或者其他可能影响到边界线的活动"⟩
theorem rule_a3235f4120e7_20 (e : Evidence) (i : Position) :
    review check_a3235f4120e7_20 e i = .prohibited ↔
    e.applies check_a3235f4120e7_20 i (words check_a3235f4120e7_20 i) = .yes ∧
    e.fact check_a3235f4120e7_20 i (words check_a3235f4120e7_20 i) = .yes :=
  positive_iff check_a3235f4120e7_20 e i
example : tests check_a3235f4120e7_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十二条（节选）　在界河禁止下列行为：（一）非法跨越国界线进行捕捞、运输、接驳等活动；（二）船舶以及其他水上移动装置、浮动设施非法跨越国界线在外方一侧停靠；
按引导语核对前两项禁止事项
-/
def check_a3235f4120e7_22 : Rule :=
  ⟨"在界河禁止下列行为", .ban, "非法跨越国界线进行捕捞、运输、接驳等活动", "船舶以及其他水上移动装置、浮动设施非法跨越国界线在外方一侧停靠"⟩
theorem rule_a3235f4120e7_22 (e : Evidence) (i : Position) :
    review check_a3235f4120e7_22 e i = .prohibited ↔
    e.applies check_a3235f4120e7_22 i (words check_a3235f4120e7_22 i) = .yes ∧
    e.fact check_a3235f4120e7_22 i (words check_a3235f4120e7_22 i) = .yes :=
  positive_iff check_a3235f4120e7_22 e i
example : tests check_a3235f4120e7_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第三十三条（节选）　违反本条例第二十二条规定，有下列情形之一的，责令停止违法行为、恢复原状，给予警告，并处五百元以下罚款；情节严重的，并处五百元以上五千元以下罚款：（一）非法跨越国界线进行捕捞、运输、接驳等活动的；（二）船舶以及其他水上移动装置、浮动设施非法跨越国界线在外方一侧停靠的；
按引导语核对前两项的归属
-/
def check_a3235f4120e7_33 : Rule :=
  ⟨"违反本条例第二十二条规定，有下列情形之一的，责令停止违法行为、恢复原状，给予警告，并处五百元以下罚款；情节严重的，并处五百元以上五千元以下罚款", .member, "非法跨越国界线进行捕捞、运输、接驳等活动的", "船舶以及其他水上移动装置、浮动设施非法跨越国界线在外方一侧停靠的"⟩
theorem rule_a3235f4120e7_33 (e : Evidence) (i : Position) :
    review check_a3235f4120e7_33 e i = .listed ↔
    e.applies check_a3235f4120e7_33 i (words check_a3235f4120e7_33 i) = .yes ∧
    e.fact check_a3235f4120e7_33 i (words check_a3235f4120e7_33 i) = .yes :=
  positive_iff check_a3235f4120e7_33 e i
example : tests check_a3235f4120e7_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十五条（节选）　行人有下列行为之一的，处10元罚款：（一）未按交通信号通行的；（二）违反限制通行、禁止通行或者交通管制的；
按引导语核对前两项的归属
-/
def check_2ae4e0e4396f_55 : Rule :=
  ⟨"行人有下列行为之一的，处10元罚款", .member, "未按交通信号通行的", "违反限制通行、禁止通行或者交通管制的"⟩
theorem rule_2ae4e0e4396f_55 (e : Evidence) (i : Position) :
    review check_2ae4e0e4396f_55 e i = .listed ↔
    e.applies check_2ae4e0e4396f_55 i (words check_2ae4e0e4396f_55 i) = .yes ∧
    e.fact check_2ae4e0e4396f_55 i (words check_2ae4e0e4396f_55 i) = .yes :=
  positive_iff check_2ae4e0e4396f_55 e i
example : tests check_2ae4e0e4396f_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第五十七条（节选）　行人、乘车人有下列行为之一的，处50元罚款：（一）行人不避让执行紧急任务的警车、消防车、救护车、工程救险车的；（二）行人扒车、追车、强行拦车、抛物击车或者实施妨碍道路交通安全的其他行为的；
按引导语核对前两项的归属
-/
def check_2ae4e0e4396f_57 : Rule :=
  ⟨"行人、乘车人有下列行为之一的，处50元罚款", .member, "行人不避让执行紧急任务的警车、消防车、救护车、工程救险车的", "行人扒车、追车、强行拦车、抛物击车或者实施妨碍道路交通安全的其他行为的"⟩
theorem rule_2ae4e0e4396f_57 (e : Evidence) (i : Position) :
    review check_2ae4e0e4396f_57 e i = .listed ↔
    e.applies check_2ae4e0e4396f_57 i (words check_2ae4e0e4396f_57 i) = .yes ∧
    e.fact check_2ae4e0e4396f_57 i (words check_2ae4e0e4396f_57 i) = .yes :=
  positive_iff check_2ae4e0e4396f_57 e i
example : tests check_2ae4e0e4396f_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十四条（节选）　机动车驾驶人有下列行为之一的，处150元罚款：（一）违反会车、超车、掉头、倒车规定的，但在超车、会车时未按规定使用灯光装置的按照本条例第六十三条第十一项的规定处罚；（二）通过交叉路口和人行横道，不按规定减速、让行、停车等候或者不按规定路线行驶的，但在通过交叉路口时未按规定使用灯光装置的按照本条例第六十三条第十一项的规定处罚；
按引导语核对前两项的归属
-/
def check_2ae4e0e4396f_64 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处150元罚款", .member, "违反会车、超车、掉头、倒车规定的，但在超车、会车时未按规定使用灯光装置的按照本条例第六十三条第十一项的规定处罚", "通过交叉路口和人行横道，不按规定减速、让行、停车等候或者不按规定路线行驶的，但在通过交叉路口时未按规定使用灯光装置的按照本条例第六十三条第十一项的规定处罚"⟩
theorem rule_2ae4e0e4396f_64 (e : Evidence) (i : Position) :
    review check_2ae4e0e4396f_64 e i = .listed ↔
    e.applies check_2ae4e0e4396f_64 i (words check_2ae4e0e4396f_64 i) = .yes ∧
    e.fact check_2ae4e0e4396f_64 i (words check_2ae4e0e4396f_64 i) = .yes :=
  positive_iff check_2ae4e0e4396f_64 e i
example : tests check_2ae4e0e4396f_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第六十五条（节选）　机动车驾驶人有下列行为之一的，处200元罚款：（一）上道路行驶的机动车未悬挂机动车号牌，故意遮挡、污损或者不按规定安装机动车号牌的；（二）擅自喷涂警车、消防车、救护车、工程救险车专用的或者与其类似的标志图案的；
按引导语核对前两项的归属
-/
def check_2ae4e0e4396f_65 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处200元罚款", .member, "上道路行驶的机动车未悬挂机动车号牌，故意遮挡、污损或者不按规定安装机动车号牌的", "擅自喷涂警车、消防车、救护车、工程救险车专用的或者与其类似的标志图案的"⟩
theorem rule_2ae4e0e4396f_65 (e : Evidence) (i : Position) :
    review check_2ae4e0e4396f_65 e i = .listed ↔
    e.applies check_2ae4e0e4396f_65 i (words check_2ae4e0e4396f_65 i) = .yes ∧
    e.fact check_2ae4e0e4396f_65 i (words check_2ae4e0e4396f_65 i) = .yes :=
  positive_iff check_2ae4e0e4396f_65 e i
example : tests check_2ae4e0e4396f_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十五条（节选）　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，没收违法所得，并处500元以上5000元以下的罚款；情节严重的，由原许可机关吊销其经营许可证：（一）不按照经营许可核定的范围、方式、种类、场所从事经营活动的；（二）机动车驾驶员培训机构不按照规定签发培训记录或者聘用不符合国家规定条件的人员担任教练员的；
按引导语核对前两项的归属
-/
def check_80f6237fcd7d_35 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，没收违法所得，并处500元以上5000元以下的罚款；情节严重的，由原许可机关吊销其经营许可证", .member, "不按照经营许可核定的范围、方式、种类、场所从事经营活动的", "机动车驾驶员培训机构不按照规定签发培训记录或者聘用不符合国家规定条件的人员担任教练员的"⟩
theorem rule_80f6237fcd7d_35 (e : Evidence) (i : Position) :
    review check_80f6237fcd7d_35 e i = .listed ↔
    e.applies check_80f6237fcd7d_35 i (words check_80f6237fcd7d_35 i) = .yes ∧
    e.fact check_80f6237fcd7d_35 i (words check_80f6237fcd7d_35 i) = .yes :=
  positive_iff check_80f6237fcd7d_35 e i
example : tests check_80f6237fcd7d_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
原文节选
第三十六条（节选）　违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，没收违法所得，并处200元以上3000元以下的罚款；情节严重的，由原许可机关吊销其经营许可：（一）不按照规定悬挂或者设置运输标志的；（二）变更名称、注册地址或者车辆过户、转籍不办理相关手续的；
按引导语核对前两项的归属
-/
def check_80f6237fcd7d_36 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上道路运输管理机构责令改正，没收违法所得，并处200元以上3000元以下的罚款；情节严重的，由原许可机关吊销其经营许可", .member, "不按照规定悬挂或者设置运输标志的", "变更名称、注册地址或者车辆过户、转籍不办理相关手续的"⟩
theorem rule_80f6237fcd7d_36 (e : Evidence) (i : Position) :
    review check_80f6237fcd7d_36 e i = .listed ↔
    e.applies check_80f6237fcd7d_36 i (words check_80f6237fcd7d_36 i) = .yes ∧
    e.fact check_80f6237fcd7d_36 i (words check_80f6237fcd7d_36 i) = .yes :=
  positive_iff check_80f6237fcd7d_36 e i
example : tests check_80f6237fcd7d_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十八条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施：（一）重大建设工程；（二）可能发生严重次生灾害的建设工程；
按引导语核对前两项的归属
-/
def check_1bc0869c33b6_28 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施", .member, "重大建设工程", "可能发生严重次生灾害的建设工程"⟩
theorem rule_1bc0869c33b6_28 (e : Evidence) (i : Position) :
    review check_1bc0869c33b6_28 e i = .listed ↔
    e.applies check_1bc0869c33b6_28 i (words check_1bc0869c33b6_28 i) = .yes ∧
    e.fact check_1bc0869c33b6_28 i (words check_1bc0869c33b6_28 i) = .yes :=
  positive_iff check_1bc0869c33b6_28 e i
example : tests check_1bc0869c33b6_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十八条（节选）　县级以上人民政府应当组织地震、发展改革、公安、监察、民政、国土资源、住房城乡建设（规划）、环境保护、交通运输、水利、审计、铁路、电力、通信等有关部门和单位对下列防震减灾工作进行专项监督检查：（一）防震减灾规划的编制与实施；（二）地震监测设施建设与地震观测环境保护；
按引导语核对前两项的归属
-/
def check_1bc0869c33b6_48 : Rule :=
  ⟨"县级以上人民政府应当组织地震、发展改革、公安、监察、民政、国土资源、住房城乡建设（规划）、环境保护、交通运输、水利、审计、铁路、电力、通信等有关部门和单位对下列防震减灾工作进行专项监督检查", .member, "防震减灾规划的编制与实施", "地震监测设施建设与地震观测环境保护"⟩
theorem rule_1bc0869c33b6_48 (e : Evidence) (i : Position) :
    review check_1bc0869c33b6_48 e i = .listed ↔
    e.applies check_1bc0869c33b6_48 i (words check_1bc0869c33b6_48 i) = .yes ∧
    e.fact check_1bc0869c33b6_48 i (words check_1bc0869c33b6_48 i) = .yes :=
  positive_iff check_1bc0869c33b6_48 e i
example : tests check_1bc0869c33b6_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第六条（节选）　中小学校应当履行以下预防中小学生溺水职责：（一）对中小学生进行预防溺水知识教育，因地制宜开展游泳技能和自救技能教育，培养学生预防溺水安全意识，提高学生辨别危险水域、熟习水性的能力和自救能力；（二）出现中小学生未按时到校、学校提早或者延迟放学等特殊情形时，及时与中小学生父母或者其他监护人联系；
按引导语核对前两项义务
-/
def check_2ede376892dc_6 : Rule :=
  ⟨"中小学校应当履行以下预防中小学生溺水职责", .must, "对中小学生进行预防溺水知识教育，因地制宜开展游泳技能和自救技能教育，培养学生预防溺水安全意识，提高学生辨别危险水域、熟习水性的能力和自救能力", "出现中小学生未按时到校、学校提早或者延迟放学等特殊情形时，及时与中小学生父母或者其他监护人联系"⟩
theorem rule_2ede376892dc_6 (e : Evidence) (i : Position) :
    review check_2ede376892dc_6 e i = .fulfilled ↔
    e.applies check_2ede376892dc_6 i (words check_2ede376892dc_6 i) = .yes ∧
    e.fact check_2ede376892dc_6 i (words check_2ede376892dc_6 i) = .yes :=
  positive_iff check_2ede376892dc_6 e i
example : tests check_2ede376892dc_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第七条（节选）　村（居）民委员会应当做好下列预防未成年人犯罪工作：（一）积极开展有针对性的预防未成年人犯罪宣传活动；（二）协助公安机关维护学校周围治安；
按引导语核对前两项义务
-/
def check_7fb4ee274020_7 : Rule :=
  ⟨"村（居）民委员会应当做好下列预防未成年人犯罪工作", .must, "积极开展有针对性的预防未成年人犯罪宣传活动", "协助公安机关维护学校周围治安"⟩
theorem rule_7fb4ee274020_7 (e : Evidence) (i : Position) :
    review check_7fb4ee274020_7 e i = .fulfilled ↔
    e.applies check_7fb4ee274020_7 i (words check_7fb4ee274020_7 i) = .yes ∧
    e.fact check_7fb4ee274020_7 i (words check_7fb4ee274020_7 i) = .yes :=
  positive_iff check_7fb4ee274020_7 e i
example : tests check_7fb4ee274020_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十一条（节选）　未成年人的父母或者其他监护人是对未成年人开展预防犯罪教育的直接责任人，应当依法履行监护职责，并履行下列预防犯罪教育责任：（一）与未成年人保持沟通、交流，把握未成年人生理、心理特点和成长规律，特别关注未成年人青春期，对其成长中遇到的问题及时给予帮助和疏导；（二）对未成年人进行法律和道德教育，树立优良家风，培养未成年人的规则意识和是非观念，加强未成年人应对不法侵害的自我保护和处置能力；
按引导语核对前两项的归属
-/
def check_7fb4ee274020_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人是对未成年人开展预防犯罪教育的直接责任人，应当依法履行监护职责，并履行下列预防犯罪教育责任", .member, "与未成年人保持沟通、交流，把握未成年人生理、心理特点和成长规律，特别关注未成年人青春期，对其成长中遇到的问题及时给予帮助和疏导", "对未成年人进行法律和道德教育，树立优良家风，培养未成年人的规则意识和是非观念，加强未成年人应对不法侵害的自我保护和处置能力"⟩
theorem rule_7fb4ee274020_11 (e : Evidence) (i : Position) :
    review check_7fb4ee274020_11 e i = .listed ↔
    e.applies check_7fb4ee274020_11 i (words check_7fb4ee274020_11 i) = .yes ∧
    e.fact check_7fb4ee274020_11 i (words check_7fb4ee274020_11 i) = .yes :=
  positive_iff check_7fb4ee274020_11 e i
example : tests check_7fb4ee274020_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十一条（节选）　风景名胜区按风景资源的观赏、科学、文化价值和环境质量、规模大小、游览条件等，划分为三个等级：（一）具有一定的游览、观赏、文化或者科学价值，环境优美、规模较小、有配套设施，在市、县内有知名度的，可以申报为市、县级风景名胜区；（二）具有比较重要的游览、观赏、文化或者科学价值，景观有特色，有一定规模，配套设施比较完善，在自治区内外有知名度的，可以申报为自治区级风景名胜区；
按引导语核对前两项的归属
-/
def check_ad85c9b891b0_11 : Rule :=
  ⟨"风景名胜区按风景资源的观赏、科学、文化价值和环境质量、规模大小、游览条件等，划分为三个等级", .member, "具有一定的游览、观赏、文化或者科学价值，环境优美、规模较小、有配套设施，在市、县内有知名度的，可以申报为市、县级风景名胜区", "具有比较重要的游览、观赏、文化或者科学价值，景观有特色，有一定规模，配套设施比较完善，在自治区内外有知名度的，可以申报为自治区级风景名胜区"⟩
theorem rule_ad85c9b891b0_11 (e : Evidence) (i : Position) :
    review check_ad85c9b891b0_11 e i = .listed ↔
    e.applies check_ad85c9b891b0_11 i (words check_ad85c9b891b0_11 i) = .yes ∧
    e.fact check_ad85c9b891b0_11 i (words check_ad85c9b891b0_11 i) = .yes :=
  positive_iff check_ad85c9b891b0_11 e i
example : tests check_ad85c9b891b0_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第三十四条（节选）　风景名胜区内禁止下列行为：（一）擅自采矿、采石、挖沙、取土、安装杆线、开垦、建坟；（二）擅自围、填、堵、截自然水系；
按引导语核对前两项禁止事项
-/
def check_ad85c9b891b0_34 : Rule :=
  ⟨"风景名胜区内禁止下列行为", .ban, "擅自采矿、采石、挖沙、取土、安装杆线、开垦、建坟", "擅自围、填、堵、截自然水系"⟩
theorem rule_ad85c9b891b0_34 (e : Evidence) (i : Position) :
    review check_ad85c9b891b0_34 e i = .prohibited ↔
    e.applies check_ad85c9b891b0_34 i (words check_ad85c9b891b0_34 i) = .yes ∧
    e.fact check_ad85c9b891b0_34 i (words check_ad85c9b891b0_34 i) = .yes :=
  positive_iff check_ad85c9b891b0_34 e i
example : tests check_ad85c9b891b0_34 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第五十二条（节选）　销售下列食用农产品应当包装并标注相应标志和发证机构，包装上应当标注食用农产品名称、产地、生产者或者销售者名称、生产日期、保质期等内容：（一）获得无公害农产品、绿色食品、有机产品、农产品地理标志产品等质量标志使用权的食用农产品，但是鲜活畜、禽、水产品除外；（二）自治区人民政府农业农村部门规定的其他需要包装销售的食用农产品。
按引导语核对前两项的归属
-/
def check_17b6ffb4d880_52 : Rule :=
  ⟨"销售下列食用农产品应当包装并标注相应标志和发证机构，包装上应当标注食用农产品名称、产地、生产者或者销售者名称、生产日期、保质期等内容", .member, "获得无公害农产品、绿色食品、有机产品、农产品地理标志产品等质量标志使用权的食用农产品，但是鲜活畜、禽、水产品除外", "自治区人民政府农业农村部门规定的其他需要包装销售的食用农产品"⟩
theorem rule_17b6ffb4d880_52 (e : Evidence) (i : Position) :
    review check_17b6ffb4d880_52 e i = .listed ↔
    e.applies check_17b6ffb4d880_52 i (words check_17b6ffb4d880_52 i) = .yes ∧
    e.fact check_17b6ffb4d880_52 i (words check_17b6ffb4d880_52 i) = .yes :=
  positive_iff check_17b6ffb4d880_52 e i
example : tests check_17b6ffb4d880_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第三十九条（节选）　有下列情形之一的，由市场监督管理部门予以警告，责令限期改正；逾期不改正的，处一千元以下罚款:（一）违反本条例第十二条第三款、第二十条第三款规定，转让、出租、出借食品小作坊登记证、小餐饮登记证的；（二）违反本条例第十二条第四款、第二十条第四款规定，未在经营场所醒目位置公示食品安全相关信息的；
按引导语核对前两项的归属
-/
def check_a5651f64cedf_39 : Rule :=
  ⟨"有下列情形之一的，由市场监督管理部门予以警告，责令限期改正；逾期不改正的，处一千元以下罚款", .member, "违反本条例第十二条第三款、第二十条第三款规定，转让、出租、出借食品小作坊登记证、小餐饮登记证的", "违反本条例第十二条第四款、第二十条第四款规定，未在经营场所醒目位置公示食品安全相关信息的"⟩
theorem rule_a5651f64cedf_39 (e : Evidence) (i : Position) :
    review check_a5651f64cedf_39 e i = .listed ↔
    e.applies check_a5651f64cedf_39 i (words check_a5651f64cedf_39 i) = .yes ∧
    e.fact check_a5651f64cedf_39 i (words check_a5651f64cedf_39 i) = .yes :=
  positive_iff check_a5651f64cedf_39 e i
example : tests check_a5651f64cedf_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第四十条（节选）　有下列情形之一的，由市场监督管理部门予以警告，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款：（一）违反本条例第十三条第二款规定，未建立进货、销售台账的，不如实记录采购原辅材料、销售食品相关信息或者进货、销售台账未按照规定期限保存的；（二）违反本条例第十六条规定，未在简易包装食品包装上或者散装食品容器、外包装标明有关信息的，或者标明的内容不实的。
按引导语核对前两项的归属
-/
def check_a5651f64cedf_40 : Rule :=
  ⟨"有下列情形之一的，由市场监督管理部门予以警告，责令限期改正；逾期不改正的，处二百元以上二千元以下罚款", .member, "违反本条例第十三条第二款规定，未建立进货、销售台账的，不如实记录采购原辅材料、销售食品相关信息或者进货、销售台账未按照规定期限保存的", "违反本条例第十六条规定，未在简易包装食品包装上或者散装食品容器、外包装标明有关信息的，或者标明的内容不实的"⟩
theorem rule_a5651f64cedf_40 (e : Evidence) (i : Position) :
    review check_a5651f64cedf_40 e i = .listed ↔
    e.applies check_a5651f64cedf_40 i (words check_a5651f64cedf_40 i) = .yes ∧
    e.fact check_a5651f64cedf_40 i (words check_a5651f64cedf_40 i) = .yes :=
  positive_iff check_a5651f64cedf_40 e i
example : tests check_a5651f64cedf_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第二十三条（节选）　在地表水饮用水水源准保护区内，禁止下列行为：（一）设置对水体污染严重的工业企业、集中式污水处理厂、规模化养殖场等的排污口；（二）新建、扩建造纸、制革、印染、染料、炼焦、炼砷、炼油、电镀、农药等对水体污染严重的建设项目，改建增加排污量的建设项目;
按引导语核对前两项禁止事项
-/
def check_7196138b4e4e_23 : Rule :=
  ⟨"在地表水饮用水水源准保护区内，禁止下列行为", .ban, "设置对水体污染严重的工业企业、集中式污水处理厂、规模化养殖场等的排污口", "新建、扩建造纸、制革、印染、染料、炼焦、炼砷、炼油、电镀、农药等对水体污染严重的建设项目，改建增加排污量的建设项目"⟩
theorem rule_7196138b4e4e_23 (e : Evidence) (i : Position) :
    review check_7196138b4e4e_23 e i = .prohibited ↔
    e.applies check_7196138b4e4e_23 i (words check_7196138b4e4e_23 i) = .yes ∧
    e.fact check_7196138b4e4e_23 i (words check_7196138b4e4e_23 i) = .yes :=
  positive_iff check_7196138b4e4e_23 e i
example : tests check_7196138b4e4e_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十一条（节选）　农业合作领域包括:（一）农业生产（包括种植业、林业、畜牧业、渔业）;（二）农产品（包括农牧产品、林产品、水产品）加工、储运、质量安全和市场营销;
按引导语核对前两项的归属
-/
def check_f121466f2ac8_11 : Rule :=
  ⟨"农业合作领域包括", .member, "农业生产（包括种植业、林业、畜牧业、渔业）", "农产品（包括农牧产品、林产品、水产品）加工、储运、质量安全和市场营销"⟩
theorem rule_f121466f2ac8_11 (e : Evidence) (i : Position) :
    review check_f121466f2ac8_11 e i = .listed ↔
    e.applies check_f121466f2ac8_11 i (words check_f121466f2ac8_11 i) = .yes ∧
    e.fact check_f121466f2ac8_11 i (words check_f121466f2ac8_11 i) = .yes :=
  positive_iff check_f121466f2ac8_11 e i
example : tests check_f121466f2ac8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
