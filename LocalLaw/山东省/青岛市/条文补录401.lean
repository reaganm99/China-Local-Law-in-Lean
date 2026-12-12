import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第三十七条（节选）　中小企业在境外投资、开拓国际市场的，有关部门应当按照规定提供通关、退税、用汇以及人员出入境等方面的便利。
条件义务
-/
def check_a7b60cb15b17_37 : Clause := .duty "中小企业在境外投资、开拓国际市场的" "有关部门" "按照规定提供通关、退税、用汇以及人员出入境等方面的便利"
theorem rule_a7b60cb15b17_37 (f : Key → Fact) :
    evaluate check_a7b60cb15b17_37 f = .opposed ↔ Opposed check_a7b60cb15b17_37 f :=
  opposed_iff _ _
example : probes check_a7b60cb15b17_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十七条（节选）　建设单位应当与中小学校商定补偿方案和对在校学生继续进行正常教育教学活动的保障措施，并书面报告教育行政部门。
并列义务
-/
def check_ac34d7313b31_17 : Clause := .both "建设单位" "与中小学校商定补偿方案和对在校学生继续进行正常教育教学活动的保障措施" "书面报告教育行政部门"
theorem rule_ac34d7313b31_17 (f : Key → Fact) :
    evaluate check_ac34d7313b31_17 f = .opposed ↔ Opposed check_ac34d7313b31_17 f :=
  opposed_iff _ _
example : probes check_ac34d7313b31_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十三条（节选）　有关机关、组织应当对代表提出建议、批评和意见给予支持，并及时提供相关工作情况和信息资料。
并列义务
-/
def check_7c242b95790f_13 : Clause := .both "有关机关、组织" "对代表提出建议、批评和意见给予支持" "及时提供相关工作情况和信息资料"
theorem rule_7c242b95790f_13 (f : Key → Fact) :
    evaluate check_7c242b95790f_13 f = .opposed ↔ Opposed check_7c242b95790f_13 f :=
  opposed_iff _ _
example : probes check_7c242b95790f_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第十八条（节选）　对于代表本人要求予以保密或者代表所提建议、批评和意见有可能使代表或者当事人受到打击、报复、要挟等行为侵害的，交办单位、承办单位应当为其保密。
条件义务
-/
def check_7c242b95790f_18 : Clause := .duty "对于代表本人要求予以保密或者代表所提建议、批评和意见有可能使代表或者当事人受到打击、报复、要挟等行为侵害的" "交办单位、承办单位" "为其保密"
theorem rule_7c242b95790f_18 (f : Key → Fact) :
    evaluate check_7c242b95790f_18 f = .opposed ↔ Opposed check_7c242b95790f_18 f :=
  opposed_iff _ _
example : probes check_7c242b95790f_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市价格条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5627b306aa
原文节选
第二十七条（节选）　价格主管部门应当对受理的举报及时处理、反馈，并为举报人保密。
并列义务
-/
def check_236e3f1c5b66_27 : Clause := .both "价格主管部门" "对受理的举报及时处理、反馈" "为举报人保密"
theorem rule_236e3f1c5b66_27 (f : Key → Fact) :
    evaluate check_236e3f1c5b66_27 f = .opposed ↔ Opposed check_236e3f1c5b66_27 f :=
  opposed_iff _ _
example : probes check_236e3f1c5b66_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第十九条（节选）　市场主体委托实施中介服务的，政府及其有关部门不得指定或者变相指定中介服务机构。
条件禁止
-/
def check_b9ee649dd88f_19 : Clause := .ban "市场主体委托实施中介服务的" "政府及其有关部门" "指定或者变相指定中介服务机构"
theorem rule_b9ee649dd88f_19 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_19 f = .opposed ↔ Opposed check_b9ee649dd88f_19 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十二条（节选）　部门之间职责不清或者有争议的，机构编制机关应当及时予以明确。
条件义务
-/
def check_b9ee649dd88f_22 : Clause := .duty "部门之间职责不清或者有争议的" "机构编制机关" "及时予以明确"
theorem rule_b9ee649dd88f_22 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_22 f = .opposed ↔ Opposed check_b9ee649dd88f_22 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十四条（节选）　政务服务事项实行容缺受理的，应当明确并公布必要申请材料目录和可容缺的申请材料目录。
条件义务
-/
def check_b9ee649dd88f_24 : Clause := .duty "政务服务事项实行容缺受理的" "" "明确并公布必要申请材料目录和可容缺的申请材料目录"
theorem rule_b9ee649dd88f_24 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_24 f = .opposed ↔ Opposed check_b9ee649dd88f_24 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第二十七条（节选）　申请人以承诺方式取得行政审批决定的，行政审批部门应当在推送信息时予以明确。
条件义务
-/
def check_b9ee649dd88f_27 : Clause := .duty "申请人以承诺方式取得行政审批决定的" "行政审批部门" "在推送信息时予以明确"
theorem rule_b9ee649dd88f_27 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_27 f = .opposed ↔ Opposed check_b9ee649dd88f_27 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第三十八条（节选）　制定机关应当定期评估涉及市场主体的政策措施执行情况及实施效果，并根据评估结果及时对政策措施进行调整。
并列义务
-/
def check_b9ee649dd88f_38 : Clause := .both "制定机关" "定期评估涉及市场主体的政策措施执行情况及实施效果" "根据评估结果及时对政策措施进行调整"
theorem rule_b9ee649dd88f_38 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_38 f = .opposed ↔ Opposed check_b9ee649dd88f_38 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第四十三条（节选）　政府及其有关部门不依法履行政策承诺或者合同的，应当依法承担相应的法律责任。
条件义务
-/
def check_b9ee649dd88f_43 : Clause := .duty "政府及其有关部门不依法履行政策承诺或者合同的" "" "依法承担相应的法律责任"
theorem rule_b9ee649dd88f_43 (f : Key → Fact) :
    evaluate check_b9ee649dd88f_43 f = .opposed ↔ Opposed check_b9ee649dd88f_43 f :=
  opposed_iff _ _
example : probes check_b9ee649dd88f_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第七条（节选）　确需变更的，应当报原审批机关批准。
条件义务
-/
def check_9ebeece0cf03_7 : Clause := .duty "确需变更的" "" "报原审批机关批准"
theorem rule_9ebeece0cf03_7 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_7 f = .opposed ↔ Opposed check_9ebeece0cf03_7 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十五条（节选）　单位用户变更用热面积、用热量以及其他用热登记事项的，应当到供热单位办理变更手续。
条件义务
-/
def check_9ebeece0cf03_35 : Clause := .duty "单位用户变更用热面积、用热量以及其他用热登记事项的" "" "到供热单位办理变更手续"
theorem rule_9ebeece0cf03_35 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_35 f = .opposed ↔ Opposed check_9ebeece0cf03_35 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第五十二条（节选）　对采暖期内未供热的，供热单位应当按照实际未供天数全额向用户退还热费。
条件义务
-/
def check_9ebeece0cf03_52 : Clause := .duty "对采暖期内未供热的" "供热单位" "按照实际未供天数全额向用户退还热费"
theorem rule_9ebeece0cf03_52 (f : Key → Fact) :
    evaluate check_9ebeece0cf03_52 f = .opposed ↔ Opposed check_9ebeece0cf03_52 f :=
  opposed_iff _ _
example : probes check_9ebeece0cf03_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第十四条（节选）　依法改变建筑物使用性质的，应当按照改变使用性质后的标准配建停车泊位。
条件义务
-/
def check_709e18a77cb9_14 : Clause := .duty "依法改变建筑物使用性质的" "" "按照改变使用性质后的标准配建停车泊位"
theorem rule_709e18a77cb9_14 (f : Key → Fact) :
    evaluate check_709e18a77cb9_14 f = .opposed ↔ Opposed check_709e18a77cb9_14 f :=
  opposed_iff _ _
example : probes check_709e18a77cb9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第二十一条（节选）　利用人民防空工程建设停车场的，应当遵守人民防空工程管理法律、法规规定。
条件义务
-/
def check_709e18a77cb9_21 : Clause := .duty "利用人民防空工程建设停车场的" "" "遵守人民防空工程管理法律、法规规定"
theorem rule_709e18a77cb9_21 (f : Key → Fact) :
    evaluate check_709e18a77cb9_21 f = .opposed ↔ Opposed check_709e18a77cb9_21 f :=
  opposed_iff _ _
example : probes check_709e18a77cb9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第三十二条（节选）　因举办大型活动或者城市基础设施建设需要临时占用道路停车泊位的，公安机关交通管理部门应当及时向社会公告。
条件义务
-/
def check_709e18a77cb9_32 : Clause := .duty "因举办大型活动或者城市基础设施建设需要临时占用道路停车泊位的" "公安机关交通管理部门" "及时向社会公告"
theorem rule_709e18a77cb9_32 (f : Key → Fact) :
    evaluate check_709e18a77cb9_32 f = .opposed ↔ Opposed check_709e18a77cb9_32 f :=
  opposed_iff _ _
example : probes check_709e18a77cb9_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第四条（节选）　市、区（市）人民政府应当将全民健身工作所需经费列入本级财政预算，并建立与全民健身需求和国民经济社会发展水平相适应的财政保障机制。
并列义务
-/
def check_ee8c890a4a03_4 : Clause := .both "市、区（市）人民政府" "将全民健身工作所需经费列入本级财政预算" "建立与全民健身需求和国民经济社会发展水平相适应的财政保障机制"
theorem rule_ee8c890a4a03_4 (f : Key → Fact) :
    evaluate check_ee8c890a4a03_4 f = .opposed ↔ Opposed check_ee8c890a4a03_4 f :=
  opposed_iff _ _
example : probes check_ee8c890a4a03_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第二十二条（节选）　学校开放体育场地设施的，应当免费。
条件义务
-/
def check_ee8c890a4a03_22 : Clause := .duty "学校开放体育场地设施的" "" "免费"
theorem rule_ee8c890a4a03_22 (f : Key → Fact) :
    evaluate check_ee8c890a4a03_22 f = .opposed ↔ Opposed check_ee8c890a4a03_22 f :=
  opposed_iff _ _
example : probes check_ee8c890a4a03_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第九条（节选）　达不到前列标准的，区（市）人民政府应当通过购置、置换、租赁等方式解决。
条件义务
-/
def check_ad080f2d3d6f_9 : Clause := .duty "达不到前列标准的" "区（市）人民政府" "通过购置、置换、租赁等方式解决"
theorem rule_ad080f2d3d6f_9 (f : Key → Fact) :
    evaluate check_ad080f2d3d6f_9 f = .opposed ↔ Opposed check_ad080f2d3d6f_9 f :=
  opposed_iff _ _
example : probes check_ad080f2d3d6f_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二十条（节选）　社区卫生服务机构已经建立老年人电子健康档案的，应当与社区养老服务中心共享有关信息。
条件义务
-/
def check_ad080f2d3d6f_20 : Clause := .duty "社区卫生服务机构已经建立老年人电子健康档案的" "" "与社区养老服务中心共享有关信息"
theorem rule_ad080f2d3d6f_20 (f : Key → Fact) :
    evaluate check_ad080f2d3d6f_20 f = .opposed ↔ Opposed check_ad080f2d3d6f_20 f :=
  opposed_iff _ _
example : probes check_ad080f2d3d6f_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第二十五条（节选）　对符合医疗机构设置条件的，卫生部门应当依法予以批准。
条件义务
-/
def check_ad080f2d3d6f_25 : Clause := .duty "对符合医疗机构设置条件的" "卫生部门" "依法予以批准"
theorem rule_ad080f2d3d6f_25 (f : Key → Fact) :
    evaluate check_ad080f2d3d6f_25 f = .opposed ↔ Opposed check_ad080f2d3d6f_25 f :=
  opposed_iff _ _
example : probes check_ad080f2d3d6f_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第十九条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_031b63057dbd_19 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_031b63057dbd_19 (f : Key → Fact) :
    evaluate check_031b63057dbd_19 f = .opposed ↔ Opposed check_031b63057dbd_19 f :=
  opposed_iff _ _
example : probes check_031b63057dbd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第三十条（节选）　专门委员会之间对地方性法规案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_031b63057dbd_30 : Clause := .duty "专门委员会之间对地方性法规案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_031b63057dbd_30 (f : Key → Fact) :
    evaluate check_031b63057dbd_30 f = .opposed ↔ Opposed check_031b63057dbd_30 f :=
  opposed_iff _ _
example : probes check_031b63057dbd_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69009075c
原文节选
第四十六条（节选）　地方性法规部分条文被修改、废止的，应当公布新的地方性法规文本。
条件义务
-/
def check_031b63057dbd_46 : Clause := .duty "地方性法规部分条文被修改、废止的" "" "公布新的地方性法规文本"
theorem rule_031b63057dbd_46 (f : Key → Fact) :
    evaluate check_031b63057dbd_46 f = .opposed ↔ Opposed check_031b63057dbd_46 f :=
  opposed_iff _ _
example : probes check_031b63057dbd_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第三十二条（节选）　受送达人是法人或者其他组织的，应当由法人的法定代表人、其他组织的主要负责人或者该法人、组织的办公室、收发室、值班室等负责收件的人签收或者盖章。
条件义务
-/
def check_fd76a97fb452_32 : Clause := .duty "受送达人是法人或者其他组织的" "" "由法人的法定代表人、其他组织的主要负责人或者该法人、组织的办公室、收发室、值班室等负责收件的人签收或者盖章"
theorem rule_fd76a97fb452_32 (f : Key → Fact) :
    evaluate check_fd76a97fb452_32 f = .opposed ↔ Opposed check_fd76a97fb452_32 f :=
  opposed_iff _ _
example : probes check_fd76a97fb452_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第三十九条（节选）　有字号的，应当在文书中注明登记的字号。
条件义务
-/
def check_fd76a97fb452_39 : Clause := .duty "有字号的" "" "在文书中注明登记的字号"
theorem rule_fd76a97fb452_39 (f : Key → Fact) :
    evaluate check_fd76a97fb452_39 f = .opposed ↔ Opposed check_fd76a97fb452_39 f :=
  opposed_iff _ _
example : probes check_fd76a97fb452_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十一条（节选）　保护类别确需调整的，应当按照原确定程序调整。
条件义务
-/
def check_be1e75f810e4_21 : Clause := .duty "保护类别确需调整的" "" "按照原确定程序调整"
theorem rule_be1e75f810e4_21 (f : Key → Fact) :
    evaluate check_be1e75f810e4_21 f = .opposed ↔ Opposed check_be1e75f810e4_21 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十五条（节选）　尚未编制保护图则且需要维护、修缮的，保护责任人应当向市、区（市）保护主管部门了解保护要求。
条件义务
-/
def check_be1e75f810e4_25 : Clause := .duty "尚未编制保护图则且需要维护、修缮的" "保护责任人" "向市、区（市）保护主管部门了解保护要求"
theorem rule_be1e75f810e4_25 (f : Key → Fact) :
    evaluate check_be1e75f810e4_25 f = .opposed ↔ Opposed check_be1e75f810e4_25 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十六条（节选）　对历史建筑和传统风貌建筑进行外部修缮装饰、添加设施以及改变结构或者使用性质的，应当依照有关法律、法规规定办理相关手续。
条件义务
-/
def check_be1e75f810e4_26 : Clause := .duty "对历史建筑和传统风貌建筑进行外部修缮装饰、添加设施以及改变结构或者使用性质的" "" "依照有关法律、法规规定办理相关手续"
theorem rule_be1e75f810e4_26 (f : Key → Fact) :
    evaluate check_be1e75f810e4_26 f = .opposed ↔ Opposed check_be1e75f810e4_26 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第二十八条（节选）　建设单位应当在实施过程中做好详细测绘、信息记录和档案资料保存工作，并及时将有关档案资料报送相关主管部门。
并列义务
-/
def check_be1e75f810e4_28 : Clause := .both "建设单位" "在实施过程中做好详细测绘、信息记录和档案资料保存工作" "及时将有关档案资料报送相关主管部门"
theorem rule_be1e75f810e4_28 (f : Key → Fact) :
    evaluate check_be1e75f810e4_28 f = .opposed ↔ Opposed check_be1e75f810e4_28 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第三十一条（节选）　由此给公民、法人或者其他组织造成财产损失的，市、区（市）人民政府应当依法给予补偿。
条件义务
-/
def check_be1e75f810e4_31 : Clause := .duty "由此给公民、法人或者其他组织造成财产损失的" "市、区（市）人民政府" "依法给予补偿"
theorem rule_be1e75f810e4_31 (f : Key → Fact) :
    evaluate check_be1e75f810e4_31 f = .opposed ↔ Opposed check_be1e75f810e4_31 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十一条（节选）　市、区（市）保护主管部门应当定期组织有关部门和专家对历史建筑和传统风貌建筑的保护利用状况进行监测评估，并将监测评估结果向社会公布。
并列义务
-/
def check_be1e75f810e4_41 : Clause := .both "市、区（市）保护主管部门" "定期组织有关部门和专家对历史建筑和传统风貌建筑的保护利用状况进行监测评估" "将监测评估结果向社会公布"
theorem rule_be1e75f810e4_41 (f : Key → Fact) :
    evaluate check_be1e75f810e4_41 f = .opposed ↔ Opposed check_be1e75f810e4_41 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十二条（节选）　市、区（市）人民政府以及相关部门应当建立历史建筑和传统风貌建筑保护执法联动响应和协作机制，并根据工作需要组织开展联合执法。
并列义务
-/
def check_be1e75f810e4_42 : Clause := .both "市、区（市）人民政府以及相关部门" "建立历史建筑和传统风貌建筑保护执法联动响应和协作机制" "根据工作需要组织开展联合执法"
theorem rule_be1e75f810e4_42 (f : Key → Fact) :
    evaluate check_be1e75f810e4_42 f = .opposed ↔ Opposed check_be1e75f810e4_42 f :=
  opposed_iff _ _
example : probes check_be1e75f810e4_42 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市品牌建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196481f05db23ca
原文节选
第二十八条（节选）　市、区（市）人民政府应当将品牌人才纳入相关专业人才序列，并按照有关规定在落户、住房、子女入学等方面给予支持。
并列义务
-/
def check_c76aa3e69189_28 : Clause := .both "市、区（市）人民政府" "将品牌人才纳入相关专业人才序列" "按照有关规定在落户、住房、子女入学等方面给予支持"
theorem rule_c76aa3e69189_28 (f : Key → Fact) :
    evaluate check_c76aa3e69189_28 f = .opposed ↔ Opposed check_c76aa3e69189_28 f :=
  opposed_iff _ _
example : probes check_c76aa3e69189_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十八条（节选）　市、区（市）人民政府应当建立完善食用农产品安全追溯系统，并对追溯系统的运行维护和升级改造安排财政资金保障。
并列义务
-/
def check_6334d38d8d0a_18 : Clause := .both "市、区（市）人民政府" "建立完善食用农产品安全追溯系统" "对追溯系统的运行维护和升级改造安排财政资金保障"
theorem rule_6334d38d8d0a_18 (f : Key → Fact) :
    evaluate check_6334d38d8d0a_18 f = .opposed ↔ Opposed check_6334d38d8d0a_18 f :=
  opposed_iff _ _
example : probes check_6334d38d8d0a_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第二十九条（节选）　对因执行应急安排和调度造成损失的，市、区（市）人民政府应当予以合理补偿。
条件义务
-/
def check_6334d38d8d0a_29 : Clause := .duty "对因执行应急安排和调度造成损失的" "市、区（市）人民政府" "予以合理补偿"
theorem rule_6334d38d8d0a_29 (f : Key → Fact) :
    evaluate check_6334d38d8d0a_29 f = .opposed ↔ Opposed check_6334d38d8d0a_29 f :=
  opposed_iff _ _
example : probes check_6334d38d8d0a_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十条（节选）　实行就地房屋补偿的，应当在建设项目规划用地红线范围内提供补偿房屋。
条件义务
-/
def check_a5073362bb07_20 : Clause := .duty "实行就地房屋补偿的" "" "在建设项目规划用地红线范围内提供补偿房屋"
theorem rule_a5073362bb07_20 (f : Key → Fact) :
    evaluate check_a5073362bb07_20 f = .opposed ↔ Opposed check_a5073362bb07_20 f :=
  opposed_iff _ _
example : probes check_a5073362bb07_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第二十六条（节选）　实行货币补偿的，房屋征收部门应当对被征收房屋建筑面积按照征收区域新建同类非住宅商品房市场价格向被征收人支付货币补偿金。
条件义务
-/
def check_a5073362bb07_26 : Clause := .duty "实行货币补偿的" "房屋征收部门" "对被征收房屋建筑面积按照征收区域新建同类非住宅商品房市场价格向被征收人支付货币补偿金"
theorem rule_a5073362bb07_26 (f : Key → Fact) :
    evaluate check_a5073362bb07_26 f = .opposed ↔ Opposed check_a5073362bb07_26 f :=
  opposed_iff _ _
example : probes check_a5073362bb07_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十一条（节选）　被征收人或者公有房屋承租人在征收补偿协议约定的期限内搬迁腾房的，房屋征收部门应当按照有关规定给予搬迁补助费。
条件义务
-/
def check_a5073362bb07_31 : Clause := .duty "被征收人或者公有房屋承租人在征收补偿协议约定的期限内搬迁腾房的" "房屋征收部门" "按照有关规定给予搬迁补助费"
theorem rule_a5073362bb07_31 (f : Key → Fact) :
    evaluate check_a5073362bb07_31 f = .opposed ↔ Opposed check_a5073362bb07_31 f :=
  opposed_iff _ _
example : probes check_a5073362bb07_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第三十三条（节选）　房屋征收部门委托房屋征收实施单位实施征收与补偿的，应当与房屋征收实施单位签订委托协议。
条件义务
-/
def check_a5073362bb07_33 : Clause := .duty "房屋征收部门委托房屋征收实施单位实施征收与补偿的" "" "与房屋征收实施单位签订委托协议"
theorem rule_a5073362bb07_33 (f : Key → Fact) :
    evaluate check_a5073362bb07_33 f = .opposed ↔ Opposed check_a5073362bb07_33 f :=
  opposed_iff _ _
example : probes check_a5073362bb07_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十二条（节选）　建设单位或者个人需要延续依法取得的选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证等规划许可有效期的，应当在有效期届满三十日前向原发证机关提出申请。
条件义务
-/
def check_01de1bcc0d36_32 : Clause := .duty "建设单位或者个人需要延续依法取得的选址意见书、建设用地规划许可证、建设工程规划许可证、乡村建设规划许可证等规划许可有效期的" "" "在有效期届满三十日前向原发证机关提出申请"
theorem rule_01de1bcc0d36_32 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_32 f = .opposed ↔ Opposed check_01de1bcc0d36_32 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第三十八条（节选）　需要进行日照分析的，建设单位或者个人应当委托具有相应专业资质的测绘单位进行。
条件义务
-/
def check_01de1bcc0d36_38 : Clause := .duty "需要进行日照分析的" "建设单位或者个人" "委托具有相应专业资质的测绘单位进行"
theorem rule_01de1bcc0d36_38 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_38 f = .opposed ↔ Opposed check_01de1bcc0d36_38 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十一条（节选）　设计单位应当按照规划条件以及相关规划要求进行设计，并遵守法律、法规和技术标准的规定。
并列义务
-/
def check_01de1bcc0d36_41 : Clause := .both "设计单位" "按照规划条件以及相关规划要求进行设计" "遵守法律、法规和技术标准的规定"
theorem rule_01de1bcc0d36_41 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_41 f = .opposed ↔ Opposed check_01de1bcc0d36_41 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_41 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十二条（节选）　变更内容不符合控制性详细规划的，不得批准。
条件禁止
-/
def check_01de1bcc0d36_42 : Clause := .ban "变更内容不符合控制性详细规划的" "" "批准"
theorem rule_01de1bcc0d36_42 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_42 f = .opposed ↔ Opposed check_01de1bcc0d36_42 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_42 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第四十三条（节选）　经依法审定的修建性详细规划、建设工程设计方案的总平面图确需修改的，城乡规划主管部门应当听取利害关系人的意见。
条件义务
-/
def check_01de1bcc0d36_43 : Clause := .duty "经依法审定的修建性详细规划、建设工程设计方案的总平面图确需修改的" "城乡规划主管部门" "听取利害关系人的意见"
theorem rule_01de1bcc0d36_43 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_43 f = .opposed ↔ Opposed check_01de1bcc0d36_43 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第五十二条（节选）　经确定为历史文化街区、历史建筑的，文物行政部门或者城乡规划主管部门应当设置保护标志牌。
条件义务
-/
def check_01de1bcc0d36_52 : Clause := .duty "经确定为历史文化街区、历史建筑的" "文物行政部门或者城乡规划主管部门" "设置保护标志牌"
theorem rule_01de1bcc0d36_52 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_52 f = .opposed ↔ Opposed check_01de1bcc0d36_52 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十二条（节选）　市和县级市、镇人民政府应当每年向本级人民代表大会常务委员会、镇人民代表大会报告城乡规划的实施情况，并接受监督。
并列义务
-/
def check_01de1bcc0d36_62 : Clause := .both "市和县级市、镇人民政府" "每年向本级人民代表大会常务委员会、镇人民代表大会报告城乡规划的实施情况" "接受监督"
theorem rule_01de1bcc0d36_62 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_62 f = .opposed ↔ Opposed check_01de1bcc0d36_62 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十七条（节选）　城管执法部门在监督检查中发现违法建设活动的，应当当场予以制止并及时查处。
条件义务
-/
def check_01de1bcc0d36_67 : Clause := .duty "城管执法部门在监督检查中发现违法建设活动的" "" "当场予以制止并及时查处"
theorem rule_01de1bcc0d36_67 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_67 f = .opposed ↔ Opposed check_01de1bcc0d36_67 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_67 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第七十九条（节选）　阻碍国家工作人员依法执行公务的，公安机关应当依法处置。
条件义务
-/
def check_01de1bcc0d36_79 : Clause := .duty "阻碍国家工作人员依法执行公务的" "公安机关" "依法处置"
theorem rule_01de1bcc0d36_79 (f : Key → Fact) :
    evaluate check_01de1bcc0d36_79 f = .opposed ↔ Opposed check_01de1bcc0d36_79 f :=
  opposed_iff _ _
example : probes check_01de1bcc0d36_79 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfca1edc5a33
原文节选
第十一条（节选）　市供水管理机构或者区（市）城市供水行政主管部门以及建设行政主管部门认为设计方案不符合有关规范和技术标准的，应当书面告知其修改。
条件义务
-/
def check_4b925ffb6665_11 : Clause := .duty "市供水管理机构或者区（市）城市供水行政主管部门以及建设行政主管部门认为设计方案不符合有关规范和技术标准的" "" "书面告知其修改"
theorem rule_4b925ffb6665_11 (f : Key → Fact) :
    evaluate check_4b925ffb6665_11 f = .opposed ↔ Opposed check_4b925ffb6665_11 f :=
  opposed_iff _ _
example : probes check_4b925ffb6665_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十二条（节选）　未经验线或者验线不合格的，不得开工建设。
条件禁止
-/
def check_73108cbece54_12 : Clause := .ban "未经验线或者验线不合格的" "" "开工建设"
theorem rule_73108cbece54_12 (f : Key → Fact) :
    evaluate check_73108cbece54_12 f = .opposed ↔ Opposed check_73108cbece54_12 f :=
  opposed_iff _ _
example : probes check_73108cbece54_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十四条（节选）　未经规划验收或者验收不符合规划条件和规划许可内容的，建设单位不得组织竣工验收。
条件禁止
-/
def check_73108cbece54_14 : Clause := .ban "未经规划验收或者验收不符合规划条件和规划许可内容的" "建设单位" "组织竣工验收"
theorem rule_73108cbece54_14 (f : Key → Fact) :
    evaluate check_73108cbece54_14 f = .opposed ↔ Opposed check_73108cbece54_14 f :=
  opposed_iff _ _
example : probes check_73108cbece54_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第十七条（节选）　因地下管线工程建设需要占用、挖掘道路的，应当严格控制道路占用、挖掘的总量、规模和施工时间。
条件义务
-/
def check_73108cbece54_17 : Clause := .duty "因地下管线工程建设需要占用、挖掘道路的" "" "严格控制道路占用、挖掘的总量、规模和施工时间"
theorem rule_73108cbece54_17 (f : Key → Fact) :
    evaluate check_73108cbece54_17 f = .opposed ↔ Opposed check_73108cbece54_17 f :=
  opposed_iff _ _
example : probes check_73108cbece54_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186f7e16d6192
原文节选
第三十四条（节选）　有关部门和单位应当予以配合，并于普查、补测补绘结束后一个月内将形成的地下管线档案移交城建档案管理机构。
并列义务
-/
def check_73108cbece54_34 : Clause := .both "有关部门和单位" "予以配合" "于普查、补测补绘结束后一个月内将形成的地下管线档案移交城建档案管理机构"
theorem rule_73108cbece54_34 (f : Key → Fact) :
    evaluate check_73108cbece54_34 f = .opposed ↔ Opposed check_73108cbece54_34 f :=
  opposed_iff _ _
example : probes check_73108cbece54_34 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十二条（节选）　房地产开发企业申请联合验收的，有关部门应当组织联合验收。
条件义务
-/
def check_3758a3a7b6e2_22 : Clause := .duty "房地产开发企业申请联合验收的" "有关部门" "组织联合验收"
theorem rule_3758a3a7b6e2_22 (f : Key → Fact) :
    evaluate check_3758a3a7b6e2_22 f = .opposed ↔ Opposed check_3758a3a7b6e2_22 f :=
  opposed_iff _ _
example : probes check_3758a3a7b6e2_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十五条（节选）　配套公共服务设施由政府回购的，房地产开发企业应当将产权移交所在地人民政府或者有关部门。
条件义务
-/
def check_3758a3a7b6e2_25 : Clause := .duty "配套公共服务设施由政府回购的" "房地产开发企业" "将产权移交所在地人民政府或者有关部门"
theorem rule_3758a3a7b6e2_25 (f : Key → Fact) :
    evaluate check_3758a3a7b6e2_25 f = .opposed ↔ Opposed check_3758a3a7b6e2_25 f :=
  opposed_iff _ _
example : probes check_3758a3a7b6e2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284844170754
原文节选
第二十七条（节选）　未取得商品房预售许可证的，不得以任何形式进行商品房预售。
条件禁止
-/
def check_3758a3a7b6e2_27 : Clause := .ban "未取得商品房预售许可证的" "" "以任何形式进行商品房预售"
theorem rule_3758a3a7b6e2_27 (f : Key → Fact) :
    evaluate check_3758a3a7b6e2_27 f = .opposed ↔ Opposed check_3758a3a7b6e2_27 f :=
  opposed_iff _ _
example : probes check_3758a3a7b6e2_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十一条（节选）　确需调整的，应当按照原审批程序报批。
条件义务
-/
def check_12abdb80a507_11 : Clause := .duty "确需调整的" "" "按照原审批程序报批"
theorem rule_12abdb80a507_11 (f : Key → Fact) :
    evaluate check_12abdb80a507_11 f = .opposed ↔ Opposed check_12abdb80a507_11 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十八条（节选）　建设项目因土地供应限制而需要调整绿地率的，应当由城乡规划主管部门按照控制性详细规划予以确定。
条件义务
-/
def check_12abdb80a507_18 : Clause := .duty "建设项目因土地供应限制而需要调整绿地率的" "" "由城乡规划主管部门按照控制性详细规划予以确定"
theorem rule_12abdb80a507_18 (f : Key → Fact) :
    evaluate check_12abdb80a507_18 f = .opposed ↔ Opposed check_12abdb80a507_18 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十八条（节选）　市城市园林绿化行政主管部门应当定期对全市城市绿化的建设、保护和管理进行监督检查，并将监督检查情况报市人民政府。
并列义务
-/
def check_12abdb80a507_38 : Clause := .both "市城市园林绿化行政主管部门" "定期对全市城市绿化的建设、保护和管理进行监督检查" "将监督检查情况报市人民政府"
theorem rule_12abdb80a507_38 (f : Key → Fact) :
    evaluate check_12abdb80a507_38 f = .opposed ↔ Opposed check_12abdb80a507_38 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第四十二条（节选）　城管执法部门对被许可人违反园林绿化行政许可决定的行为作出行政处罚决定的，应当同时将行政处罚决定书复印件以及相关材料抄送城市园林绿化行政主管部门。
条件义务
-/
def check_12abdb80a507_42 : Clause := .duty "城管执法部门对被许可人违反园林绿化行政许可决定的行为作出行政处罚决定的" "" "同时将行政处罚决定书复印件以及相关材料抄送城市园林绿化行政主管部门"
theorem rule_12abdb80a507_42 (f : Key → Fact) :
    evaluate check_12abdb80a507_42 f = .opposed ↔ Opposed check_12abdb80a507_42 f :=
  opposed_iff _ _
example : probes check_12abdb80a507_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十六条（节选）　城市风貌保护相关规划涉及海域使用的，应当符合海洋功能区划或者与海洋功能区划相衔接。
条件义务
-/
def check_f8e0212388ad_16 : Clause := .duty "城市风貌保护相关规划涉及海域使用的" "" "符合海洋功能区划或者与海洋功能区划相衔接"
theorem rule_f8e0212388ad_16 (f : Key → Fact) :
    evaluate check_f8e0212388ad_16 f = .opposed ↔ Opposed check_f8e0212388ad_16 f :=
  opposed_iff _ _
example : probes check_f8e0212388ad_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十七条（节选）　经批准对山体绿线调整的，不得减少绿线范围内的绿地面积。
条件禁止
-/
def check_f8e0212388ad_27 : Clause := .ban "经批准对山体绿线调整的" "" "减少绿线范围内的绿地面积"
theorem rule_f8e0212388ad_27 (f : Key → Fact) :
    evaluate check_f8e0212388ad_27 f = .opposed ↔ Opposed check_f8e0212388ad_27 f :=
  opposed_iff _ _
example : probes check_f8e0212388ad_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十二条（节选）　新建、改建、扩建建设项目需要配套建设排水设施的，应当与主体工程同时设计、同时施工、同时投入使用。
条件义务
-/
def check_4b3429cc2146_12 : Clause := .duty "新建、改建、扩建建设项目需要配套建设排水设施的" "" "与主体工程同时设计、同时施工、同时投入使用"
theorem rule_4b3429cc2146_12 (f : Key → Fact) :
    evaluate check_4b3429cc2146_12 f = .opposed ↔ Opposed check_4b3429cc2146_12 f :=
  opposed_iff _ _
example : probes check_4b3429cc2146_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十四条（节选）　新建、改建、扩建的排水设施需要接入专用排水设施的，应当征得产权人或者管理人同意。
条件义务
-/
def check_4b3429cc2146_14 : Clause := .duty "新建、改建、扩建的排水设施需要接入专用排水设施的" "" "征得产权人或者管理人同意"
theorem rule_4b3429cc2146_14 (f : Key → Fact) :
    evaluate check_4b3429cc2146_14 f = .opposed ↔ Opposed check_4b3429cc2146_14 f :=
  opposed_iff _ _
example : probes check_4b3429cc2146_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第十六条（节选）　对验收合格且资料齐全的，排水主管部门不得拒绝接收。
条件禁止
-/
def check_4b3429cc2146_16 : Clause := .ban "对验收合格且资料齐全的" "排水主管部门" "拒绝接收"
theorem rule_4b3429cc2146_16 (f : Key → Fact) :
    evaluate check_4b3429cc2146_16 f = .opposed ↔ Opposed check_4b3429cc2146_16 f :=
  opposed_iff _ _
example : probes check_4b3429cc2146_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市城镇排水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195130c76c01d21
原文节选
第三十二条（节选）　公共排水设施由维护运营单位负责维护管理的，排水主管部门应当加强对维护运营单位的指导和监督管理。
条件义务
-/
def check_4b3429cc2146_32 : Clause := .duty "公共排水设施由维护运营单位负责维护管理的" "排水主管部门" "加强对维护运营单位的指导和监督管理"
theorem rule_4b3429cc2146_32 (f : Key → Fact) :
    evaluate check_4b3429cc2146_32 f = .opposed ↔ Opposed check_4b3429cc2146_32 f :=
  opposed_iff _ _
example : probes check_4b3429cc2146_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十五条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当依照法律、法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口。
条件义务
-/
def check_1f8d1c09cb9c_15 : Clause := .duty "企业事业单位和其他生产经营者向大气排放污染物的" "" "依照法律、法规和国务院生态环境主管部门的规定设置、使用大气污染物排放口"
theorem rule_1f8d1c09cb9c_15 (f : Key → Fact) :
    evaluate check_1f8d1c09cb9c_15 f = .opposed ↔ Opposed check_1f8d1c09cb9c_15 f :=
  opposed_iff _ _
example : probes check_1f8d1c09cb9c_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第十六条（节选）　锅炉不符合大气污染防治标准或者要求的，不得生产、进口、销售或者使用。
条件禁止
-/
def check_1f8d1c09cb9c_16 : Clause := .ban "锅炉不符合大气污染防治标准或者要求的" "" "生产、进口、销售或者使用"
theorem rule_1f8d1c09cb9c_16 (f : Key → Fact) :
    evaluate check_1f8d1c09cb9c_16 f = .opposed ↔ Opposed check_1f8d1c09cb9c_16 f :=
  opposed_iff _ _
example : probes check_1f8d1c09cb9c_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十六条（节选）　运输、装卸、贮存能够散发有毒有害气体或者粉尘物质的，必须采取密闭措施或者其他防护措施。
条件义务
-/
def check_1f8d1c09cb9c_26 : Clause := .duty "运输、装卸、贮存能够散发有毒有害气体或者粉尘物质的" "" "采取密闭措施或者其他防护措施"
theorem rule_1f8d1c09cb9c_26 (f : Key → Fact) :
    evaluate check_1f8d1c09cb9c_26 f = .opposed ↔ Opposed check_1f8d1c09cb9c_26 f :=
  opposed_iff _ _
example : probes check_1f8d1c09cb9c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第十七条（节选）　幼儿园变更许可事项的，应当到原审批机关、登记机关办理变更手续。
条件义务
-/
def check_a2ace94286c2_17 : Clause := .duty "幼儿园变更许可事项的" "" "到原审批机关、登记机关办理变更手续"
theorem rule_a2ace94286c2_17 (f : Key → Fact) :
    evaluate check_a2ace94286c2_17 f = .opposed ↔ Opposed check_a2ace94286c2_17 f :=
  opposed_iff _ _
example : probes check_a2ace94286c2_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第四十七条（节选）　本部门不具备相关处置能力的，应当交由有资质的危险物品处置机构及时处置。
条件义务
-/
def check_95956739203e_47 : Clause := .duty "本部门不具备相关处置能力的" "" "交由有资质的危险物品处置机构及时处置"
theorem rule_95956739203e_47 (f : Key → Fact) :
    evaluate check_95956739203e_47 f = .opposed ↔ Opposed check_95956739203e_47 f :=
  opposed_iff _ _
example : probes check_95956739203e_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04c15ddb5469
原文节选
第五十五条（节选）　市、区（市）人民政府及其有关部门应当依法制定生产安全事故应急救援预案，并向社会公布。
并列义务
-/
def check_95956739203e_55 : Clause := .both "市、区（市）人民政府及其有关部门" "依法制定生产安全事故应急救援预案" "向社会公布"
theorem rule_95956739203e_55 (f : Key → Fact) :
    evaluate check_95956739203e_55 f = .opposed ↔ Opposed check_95956739203e_55 f :=
  opposed_iff _ _
example : probes check_95956739203e_55 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6012c1503
原文节选
第三条（节选）　市、区（市）人民政府应当制定本行政区域的妇女发展规划，并将其纳入国民经济和社会发展规划。
并列义务
-/
def check_aecad8dee743_3 : Clause := .both "市、区（市）人民政府" "制定本行政区域的妇女发展规划" "将其纳入国民经济和社会发展规划"
theorem rule_aecad8dee743_3 (f : Key → Fact) :
    evaluate check_aecad8dee743_3 f = .opposed ↔ Opposed check_aecad8dee743_3 f :=
  opposed_iff _ _
example : probes check_aecad8dee743_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十一条（节选）　民办学校学生退学的，学校应当按照国家和省、市有关规定核退费用。
条件义务
-/
def check_05729b110018_21 : Clause := .duty "民办学校学生退学的" "学校" "按照国家和省、市有关规定核退费用"
theorem rule_05729b110018_21 (f : Key → Fact) :
    evaluate check_05729b110018_21 f = .opposed ↔ Opposed check_05729b110018_21 f :=
  opposed_iff _ _
example : probes check_05729b110018_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfceddf05bce
原文节选
第二十二条（节选）　新建、扩建民办学校的，市和区（市）人民政府应当按照公益事业用地及建设的有关规定给予优惠。
条件义务
-/
def check_05729b110018_22 : Clause := .duty "新建、扩建民办学校的" "市和区（市）人民政府" "按照公益事业用地及建设的有关规定给予优惠"
theorem rule_05729b110018_22 (f : Key → Fact) :
    evaluate check_05729b110018_22 f = .opposed ↔ Opposed check_05729b110018_22 f :=
  opposed_iff _ _
example : probes check_05729b110018_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第七条（节选）　市、区（市）人民政府应当制定优待老年人的规定，并根据经济社会发展情况适时调整优惠待遇的标准和范围。
并列义务
-/
def check_18ac2ae92b39_7 : Clause := .both "市、区（市）人民政府" "制定优待老年人的规定" "根据经济社会发展情况适时调整优惠待遇的标准和范围"
theorem rule_18ac2ae92b39_7 (f : Key → Fact) :
    evaluate check_18ac2ae92b39_7 f = .opposed ↔ Opposed check_18ac2ae92b39_7 f :=
  opposed_iff _ _
example : probes check_18ac2ae92b39_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第四十九条（节选）　被审计单位运用计算机管理财政收支、财务收支的信息系统不符合法律法规和相关规定、标准的，审计机关应当责令改正。
条件义务
-/
def check_f4da8b1917eb_49 : Clause := .duty "被审计单位运用计算机管理财政收支、财务收支的信息系统不符合法律法规和相关规定、标准的" "审计机关" "责令改正"
theorem rule_f4da8b1917eb_49 (f : Key → Fact) :
    evaluate check_f4da8b1917eb_49 f = .opposed ↔ Opposed check_f4da8b1917eb_49 f :=
  opposed_iff _ _
example : probes check_f4da8b1917eb_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十六条（节选）　出租汽车经营者合并、分立的，应当向许可机关申请办理许可变更手续。
条件义务
-/
def check_ad6801cd932a_16 : Clause := .duty "出租汽车经营者合并、分立的" "" "向许可机关申请办理许可变更手续"
theorem rule_ad6801cd932a_16 (f : Key → Fact) :
    evaluate check_ad6801cd932a_16 f = .opposed ↔ Opposed check_ad6801cd932a_16 f :=
  opposed_iff _ _
example : probes check_ad6801cd932a_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第十九条（节选）　网约车车辆报废、转让的，应当退出营运。
条件义务
-/
def check_ad6801cd932a_19 : Clause := .duty "网约车车辆报废、转让的" "" "退出营运"
theorem rule_ad6801cd932a_19 (f : Key → Fact) :
    evaluate check_ad6801cd932a_19 f = .opposed ↔ Opposed check_ad6801cd932a_19 f :=
  opposed_iff _ _
example : probes check_ad6801cd932a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d54b1ea92185d
原文节选
第三十五条（节选）　依法处理完毕的，应当立即返还车辆。
条件义务
-/
def check_ad6801cd932a_35 : Clause := .duty "依法处理完毕的" "" "立即返还车辆"
theorem rule_ad6801cd932a_35 (f : Key → Fact) :
    evaluate check_ad6801cd932a_35 f = .opposed ↔ Opposed check_ad6801cd932a_35 f :=
  opposed_iff _ _
example : probes check_ad6801cd932a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十三条（节选）　风景区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的，应当同时执行有关法律、法规的规定。
条件义务
-/
def check_2825c2053589_33 : Clause := .duty "风景区内涉及自然资源保护、利用、管理和文物保护以及自然保护区管理的" "" "同时执行有关法律、法规的规定"
theorem rule_2825c2053589_33 (f : Key → Fact) :
    evaluate check_2825c2053589_33 f = .opposed ↔ Opposed check_2825c2053589_33 f :=
  opposed_iff _ _
example : probes check_2825c2053589_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
原文节选
第十八条（节选）　主要街道和重点区域建（构）筑物临街一侧需要设置隔离设施的，应当选用透景围墙、栅栏或者以绿篱、花坛、草坪等方式处理。
条件义务
-/
def check_eabe4aa2086b_18 : Clause := .duty "主要街道和重点区域建（构）筑物临街一侧需要设置隔离设施的" "" "选用透景围墙、栅栏或者以绿篱、花坛、草坪等方式处理"
theorem rule_eabe4aa2086b_18 (f : Key → Fact) :
    evaluate check_eabe4aa2086b_18 f = .opposed ↔ Opposed check_eabe4aa2086b_18 f :=
  opposed_iff _ _
example : probes check_eabe4aa2086b_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十一条（节选）　市住房城乡建设主管部门应当向社会公布建筑废弃物资源化利用企业备案名录，并实行动态管理。
并列义务
-/
def check_47a0a6bebe7d_11 : Clause := .both "市住房城乡建设主管部门" "向社会公布建筑废弃物资源化利用企业备案名录" "实行动态管理"
theorem rule_47a0a6bebe7d_11 (f : Key → Fact) :
    evaluate check_47a0a6bebe7d_11 f = .opposed ↔ Opposed check_47a0a6bebe7d_11 f :=
  opposed_iff _ _
example : probes check_47a0a6bebe7d_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十七条（节选）　人员密集场所的房屋达到设计使用年限三分之二的，房屋使用安全责任人应当每五年委托鉴定单位进行一次房屋安全鉴定。
条件义务
-/
def check_967f3f687f43_17 : Clause := .duty "人员密集场所的房屋达到设计使用年限三分之二的" "房屋使用安全责任人" "每五年委托鉴定单位进行一次房屋安全鉴定"
theorem rule_967f3f687f43_17 (f : Key → Fact) :
    evaluate check_967f3f687f43_17 f = .opposed ↔ Opposed check_967f3f687f43_17 f :=
  opposed_iff _ _
example : probes check_967f3f687f43_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第二十六条（节选）　经鉴定单位鉴定为危险房屋的，房屋使用安全责任人应当根据房屋安全鉴定报告及时对危险房屋进行治理。
条件义务
-/
def check_967f3f687f43_26 : Clause := .duty "经鉴定单位鉴定为危险房屋的" "房屋使用安全责任人" "根据房屋安全鉴定报告及时对危险房屋进行治理"
theorem rule_967f3f687f43_26 (f : Key → Fact) :
    evaluate check_967f3f687f43_26 f = .opposed ↔ Opposed check_967f3f687f43_26 f :=
  opposed_iff _ _
example : probes check_967f3f687f43_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第三十二条（节选）　白蚁防治单位应当建立定期复查回访制度，并做好相应归档备案工作。
并列义务
-/
def check_967f3f687f43_32 : Clause := .both "白蚁防治单位" "建立定期复查回访制度" "做好相应归档备案工作"
theorem rule_967f3f687f43_32 (f : Key → Fact) :
    evaluate check_967f3f687f43_32 f = .opposed ↔ Opposed check_967f3f687f43_32 f :=
  opposed_iff _ _
example : probes check_967f3f687f43_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十四条（节选）　市、区（市）人民政府应当鼓励创建无烟单位和无烟环境，并将控制吸烟工作作为文明单位评价考核的内容之一。
并列义务
-/
def check_21266bedeb7d_14 : Clause := .both "市、区（市）人民政府" "鼓励创建无烟单位和无烟环境" "将控制吸烟工作作为文明单位评价考核的内容之一"
theorem rule_21266bedeb7d_14 (f : Key → Fact) :
    evaluate check_21266bedeb7d_14 f = .opposed ↔ Opposed check_21266bedeb7d_14 f :=
  opposed_iff _ _
example : probes check_21266bedeb7d_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十七条（节选）　教育督导机构在实施教育督导过程中发现被督导单位及其工作人员存在涉嫌违法问题的，应当依法移交相关部门处理。
条件义务
-/
def check_b1ab4f580d0f_37 : Clause := .duty "教育督导机构在实施教育督导过程中发现被督导单位及其工作人员存在涉嫌违法问题的" "" "依法移交相关部门处理"
theorem rule_b1ab4f580d0f_37 (f : Key → Fact) :
    evaluate check_b1ab4f580d0f_37 f = .opposed ↔ Opposed check_b1ab4f580d0f_37 f :=
  opposed_iff _ _
example : probes check_b1ab4f580d0f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_4d9f38e8a458_20 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_4d9f38e8a458_20 (f : Key → Fact) :
    evaluate check_4d9f38e8a458_20 f = .opposed ↔ Opposed check_4d9f38e8a458_20 f :=
  opposed_iff _ _
example : probes check_4d9f38e8a458_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第二十一条（节选）　市、区（市）人民政府以及有关部门应当健全文明行为表彰奖励制度，并对生活有困难的文明行为先进人物给予帮扶。
并列义务
-/
def check_4d9f38e8a458_21 : Clause := .both "市、区（市）人民政府以及有关部门" "健全文明行为表彰奖励制度" "对生活有困难的文明行为先进人物给予帮扶"
theorem rule_4d9f38e8a458_21 (f : Key → Fact) :
    evaluate check_4d9f38e8a458_21 f = .opposed ↔ Opposed check_4d9f38e8a458_21 f :=
  opposed_iff _ _
example : probes check_4d9f38e8a458_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第六条（节选）　文化和旅游主管部门应当确立本地旅游整体形象和推广主题，并统筹组织宣传推广工作。
并列义务
-/
def check_bf7935d78eee_6 : Clause := .both "文化和旅游主管部门" "确立本地旅游整体形象和推广主题" "统筹组织宣传推广工作"
theorem rule_bf7935d78eee_6 (f : Key → Fact) :
    evaluate check_bf7935d78eee_6 f = .opposed ↔ Opposed check_bf7935d78eee_6 f :=
  opposed_iff _ _
example : probes check_bf7935d78eee_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十八条（节选）　提供加工服务需要另收加工费的，应当明示服务内容、收费标准。
条件义务
-/
def check_bf7935d78eee_38 : Clause := .duty "提供加工服务需要另收加工费的" "" "明示服务内容、收费标准"
theorem rule_bf7935d78eee_38 (f : Key → Fact) :
    evaluate check_bf7935d78eee_38 f = .opposed ↔ Opposed check_bf7935d78eee_38 f :=
  opposed_iff _ _
example : probes check_bf7935d78eee_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第四十九条（节选）　使用休闲海钓船舶从事经营活动的，应当依法办理市场主体登记。
条件义务
-/
def check_bf7935d78eee_49 : Clause := .duty "使用休闲海钓船舶从事经营活动的" "" "依法办理市场主体登记"
theorem rule_bf7935d78eee_49 (f : Key → Fact) :
    evaluate check_bf7935d78eee_49 f = .opposed ↔ Opposed check_bf7935d78eee_49 f :=
  opposed_iff _ _
example : probes check_bf7935d78eee_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第十八条（节选）　利用无居民海岛的项目按照国家和省有关规定需由上级政府或者有关主管部门批准的，应当按照规定报批。
条件义务
-/
def check_73d64131dfb5_18 : Clause := .duty "利用无居民海岛的项目按照国家和省有关规定需由上级政府或者有关主管部门批准的" "" "按照规定报批"
theorem rule_73d64131dfb5_18 (f : Key → Fact) :
    evaluate check_73d64131dfb5_18 f = .opposed ↔ Opposed check_73d64131dfb5_18 f :=
  opposed_iff _ _
example : probes check_73d64131dfb5_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第六条（节选）　市、区（市）人民政府应当按照国家规定的条件和技术规范组织制定无疫区建设规划，并纳入当地国民经济和社会发展规划。
并列义务
-/
def check_628777519e11_6 : Clause := .both "市、区（市）人民政府" "按照国家规定的条件和技术规范组织制定无疫区建设规划" "纳入当地国民经济和社会发展规划"
theorem rule_628777519e11_6 (f : Key → Fact) :
    evaluate check_628777519e11_6 f = .opposed ↔ Opposed check_628777519e11_6 f :=
  opposed_iff _ _
example : probes check_628777519e11_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第十六条（节选）　因依法实施动物疫病强制免疫造成动物应激死亡的，应当按照国家规定给予补偿。
条件义务
-/
def check_628777519e11_16 : Clause := .duty "因依法实施动物疫病强制免疫造成动物应激死亡的" "" "按照国家规定给予补偿"
theorem rule_628777519e11_16 (f : Key → Fact) :
    evaluate check_628777519e11_16 f = .opposed ↔ Opposed check_628777519e11_16 f :=
  opposed_iff _ _
example : probes check_628777519e11_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二十条（节选）　从事鲜奶收购、加工的，不得收购或者使用未取得动物疫病检测健康证明的乳用动物生产的鲜奶。
条件禁止
-/
def check_628777519e11_20 : Clause := .ban "从事鲜奶收购、加工的" "" "收购或者使用未取得动物疫病检测健康证明的乳用动物生产的鲜奶"
theorem rule_628777519e11_20 (f : Key → Fact) :
    evaluate check_628777519e11_20 f = .opposed ↔ Opposed check_628777519e11_20 f :=
  opposed_iff _ _
example : probes check_628777519e11_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二十五条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_628777519e11_25 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_628777519e11_25 (f : Key → Fact) :
    evaluate check_628777519e11_25 f = .opposed ↔ Opposed check_628777519e11_25 f :=
  opposed_iff _ _
example : probes check_628777519e11_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第十三条（节选）　培训经营者变更许可事项的，应当报原许可机构批准。
条件义务
-/
def check_9b9ed1827e16_13 : Clause := .duty "培训经营者变更许可事项的" "" "报原许可机构批准"
theorem rule_9b9ed1827e16_13 (f : Key → Fact) :
    evaluate check_9b9ed1827e16_13 f = .opposed ↔ Opposed check_9b9ed1827e16_13 f :=
  opposed_iff _ _
example : probes check_9b9ed1827e16_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第十五条（节选）　从事从业资格培训、教练场经营业务的，应当具备国家规定的条件并向道路运输管理机构申请取得经营许可。
条件义务
-/
def check_9b9ed1827e16_15 : Clause := .duty "从事从业资格培训、教练场经营业务的" "" "具备国家规定的条件并向道路运输管理机构申请取得经营许可"
theorem rule_9b9ed1827e16_15 (f : Key → Fact) :
    evaluate check_9b9ed1827e16_15 f = .opposed ↔ Opposed check_9b9ed1827e16_15 f :=
  opposed_iff _ _
example : probes check_9b9ed1827e16_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第十六条（节选）　被许可人需要延续依法取得的行政许可有效期的，应当在有效期届满三十日前向原许可机构申请办理延续手续。
条件义务
-/
def check_9b9ed1827e16_16 : Clause := .duty "被许可人需要延续依法取得的行政许可有效期的" "" "在有效期届满三十日前向原许可机构申请办理延续手续"
theorem rule_9b9ed1827e16_16 (f : Key → Fact) :
    evaluate check_9b9ed1827e16_16 f = .opposed ↔ Opposed check_9b9ed1827e16_16 f :=
  opposed_iff _ _
example : probes check_9b9ed1827e16_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第二十九条（节选）　培训经营者应当每月对教练员进行职业道德、教学能力、安全意识的教育和考核，并组织学员对教练员的教学情况进行评议。
并列义务
-/
def check_9b9ed1827e16_29 : Clause := .both "培训经营者" "每月对教练员进行职业道德、教学能力、安全意识的教育和考核" "组织学员对教练员的教学情况进行评议"
theorem rule_9b9ed1827e16_29 (f : Key → Fact) :
    evaluate check_9b9ed1827e16_29 f = .opposed ↔ Opposed check_9b9ed1827e16_29 f :=
  opposed_iff _ _
example : probes check_9b9ed1827e16_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第十五条（节选）　市、区（市）人民政府应当将重度精神残疾人和生活困难的精神残疾人纳入免费定期服药范围，并按照规定对其住院医疗费用给予救助。
并列义务
-/
def check_99d386e0fb91_15 : Clause := .both "市、区（市）人民政府" "将重度精神残疾人和生活困难的精神残疾人纳入免费定期服药范围" "按照规定对其住院医疗费用给予救助"
theorem rule_99d386e0fb91_15 (f : Key → Fact) :
    evaluate check_99d386e0fb91_15 f = .opposed ↔ Opposed check_99d386e0fb91_15 f :=
  opposed_iff _ _
example : probes check_99d386e0fb91_15 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十九条（节选）　在实施人工影响天气作业过程中造成人员伤亡、财产损失的，市、区（市）人民政府应当组织有关部门、镇人民政府、街道办事处做好事故调查处理工作。
条件义务
-/
def check_b8060134f688_19 : Clause := .duty "在实施人工影响天气作业过程中造成人员伤亡、财产损失的" "市、区（市）人民政府" "组织有关部门、镇人民政府、街道办事处做好事故调查处理工作"
theorem rule_b8060134f688_19 (f : Key → Fact) :
    evaluate check_b8060134f688_19 f = .opposed ↔ Opposed check_b8060134f688_19 f :=
  opposed_iff _ _
example : probes check_b8060134f688_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十条（节选）　单位和个人办理保险理赔时需要气象灾害证明材料的，气象主管机构应当无偿提供。
条件义务
-/
def check_b8060134f688_20 : Clause := .duty "单位和个人办理保险理赔时需要气象灾害证明材料的" "气象主管机构" "无偿提供"
theorem rule_b8060134f688_20 (f : Key → Fact) :
    evaluate check_b8060134f688_20 f = .opposed ↔ Opposed check_b8060134f688_20 f :=
  opposed_iff _ _
example : probes check_b8060134f688_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第十六条（节选）　未经河道主管机关审查同意的，建设单位不得开工建设。
条件禁止
-/
def check_a4849ce809c9_16 : Clause := .ban "未经河道主管机关审查同意的" "建设单位" "开工建设"
theorem rule_a4849ce809c9_16 (f : Key → Fact) :
    evaluate check_a4849ce809c9_16 f = .opposed ↔ Opposed check_a4849ce809c9_16 f :=
  opposed_iff _ _
example : probes check_a4849ce809c9_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十五条（节选）　河道采砂许可证有效期届满或者累计采砂达到规定总量的，发证机关应当注销其河道采砂许可证。
条件义务
-/
def check_a4849ce809c9_45 : Clause := .duty "河道采砂许可证有效期届满或者累计采砂达到规定总量的" "发证机关" "注销其河道采砂许可证"
theorem rule_a4849ce809c9_45 (f : Key → Fact) :
    evaluate check_a4849ce809c9_45 f = .opposed ↔ Opposed check_a4849ce809c9_45 f :=
  opposed_iff _ _
example : probes check_a4849ce809c9_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第三十六条（节选）　浮山和太平山公园管理机构应当合理确定娱乐、健身等活动的区域、时段、音量，并在显著位置设置标识予以公告。
并列义务
-/
def check_a10912f5ae98_36 : Clause := .both "浮山和太平山公园管理机构" "合理确定娱乐、健身等活动的区域、时段、音量" "在显著位置设置标识予以公告"
theorem rule_a10912f5ae98_36 (f : Key → Fact) :
    evaluate check_a10912f5ae98_36 f = .opposed ↔ Opposed check_a10912f5ae98_36 f :=
  opposed_iff _ _
example : probes check_a10912f5ae98_36 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第九条（节选）　因保护海岸带使相关权利人的合法权益受到损失的，应当按照有关规定给予补偿或者赔偿。
条件义务
-/
def check_c4af96de9cfd_9 : Clause := .duty "因保护海岸带使相关权利人的合法权益受到损失的" "" "按照有关规定给予补偿或者赔偿"
theorem rule_c4af96de9cfd_9 (f : Key → Fact) :
    evaluate check_c4af96de9cfd_9 f = .opposed ↔ Opposed check_c4af96de9cfd_9 f :=
  opposed_iff _ _
example : probes check_c4af96de9cfd_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第十一条（节选）　有关部门和沿海区（市）人民政府、经济功能区管理机构编制本行业、本地区的专业规划、区域规划涉及海岸带的，应当符合海岸带综合保护与利用专项规划的强制性内容。
条件义务
-/
def check_c4af96de9cfd_11 : Clause := .duty "有关部门和沿海区（市）人民政府、经济功能区管理机构编制本行业、本地区的专业规划、区域规划涉及海岸带的" "" "符合海岸带综合保护与利用专项规划的强制性内容"
theorem rule_c4af96de9cfd_11 (f : Key → Fact) :
    evaluate check_c4af96de9cfd_11 f = .opposed ↔ Opposed check_c4af96de9cfd_11 f :=
  opposed_iff _ _
example : probes check_c4af96de9cfd_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十二条（节选）　海岸带保护涉及海洋环境、渔业资源、自然保护区、风景名胜区、海岛、湿地、城市风貌等保护管理的，应当同时执行有关法律、法规的规定。
条件义务
-/
def check_c4af96de9cfd_32 : Clause := .duty "海岸带保护涉及海洋环境、渔业资源、自然保护区、风景名胜区、海岛、湿地、城市风貌等保护管理的" "" "同时执行有关法律、法规的规定"
theorem rule_c4af96de9cfd_32 (f : Key → Fact) :
    evaluate check_c4af96de9cfd_32 f = .opposed ↔ Opposed check_c4af96de9cfd_32 f :=
  opposed_iff _ _
example : probes check_c4af96de9cfd_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170370813b04ebe
原文节选
第三十七条（节选）　市、沿海区（市）人民政府应当建立海岸带整治修复资金投入机制，并鼓励和引导社会资本参与海岸带整治修复。
并列义务
-/
def check_c4af96de9cfd_37 : Clause := .both "市、沿海区（市）人民政府" "建立海岸带整治修复资金投入机制" "鼓励和引导社会资本参与海岸带整治修复"
theorem rule_c4af96de9cfd_37 (f : Key → Fact) :
    evaluate check_c4af96de9cfd_37 f = .opposed ↔ Opposed check_c4af96de9cfd_37 f :=
  opposed_iff _ _
example : probes check_c4af96de9cfd_37 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十一条（节选）　在海洋牧场内建设人工鱼礁的，应当依法办理人工鱼礁建设审批手续。
条件义务
-/
def check_639bd327ba7c_11 : Clause := .duty "在海洋牧场内建设人工鱼礁的" "" "依法办理人工鱼礁建设审批手续"
theorem rule_639bd327ba7c_11 (f : Key → Fact) :
    evaluate check_639bd327ba7c_11 f = .opposed ↔ Opposed check_639bd327ba7c_11 f :=
  opposed_iff _ _
example : probes check_639bd327ba7c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第十三条（节选）　海洋牧场需要配套建设岸基设施、休闲经营码头、游客服务中心等功能设施的，市、相关区（市）人民政府应当依法对海洋牧场配套设施用地给予支持。
条件义务
-/
def check_639bd327ba7c_13 : Clause := .duty "海洋牧场需要配套建设岸基设施、休闲经营码头、游客服务中心等功能设施的" "市、相关区（市）人民政府" "依法对海洋牧场配套设施用地给予支持"
theorem rule_639bd327ba7c_13 (f : Key → Fact) :
    evaluate check_639bd327ba7c_13 f = .opposed ↔ Opposed check_639bd327ba7c_13 f :=
  opposed_iff _ _
example : probes check_639bd327ba7c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第二十六条（节选）　海洋牧场生产经营中造成海洋环境污染或者严重破坏海洋景观的，海洋牧场经营者应当予以恢复和整治。
条件义务
-/
def check_639bd327ba7c_26 : Clause := .duty "海洋牧场生产经营中造成海洋环境污染或者严重破坏海洋景观的" "海洋牧场经营者" "予以恢复和整治"
theorem rule_639bd327ba7c_26 (f : Key → Fact) :
    evaluate check_639bd327ba7c_26 f = .opposed ↔ Opposed check_639bd327ba7c_26 f :=
  opposed_iff _ _
example : probes check_639bd327ba7c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第十九条（节选）　经批准填海的，应当采取先围后填的方式。
条件义务
-/
def check_aaa49c3aa5b6_19 : Clause := .duty "经批准填海的" "" "采取先围后填的方式"
theorem rule_aaa49c3aa5b6_19 (f : Key → Fact) :
    evaluate check_aaa49c3aa5b6_19 f = .opposed ↔ Opposed check_aaa49c3aa5b6_19 f :=
  opposed_iff _ _
example : probes check_aaa49c3aa5b6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02351616d5ceb
原文节选
第二十一条（节选）　在其区域外建设海岸、海洋工程项目的，不得损害上述区域的环境质量。
条件禁止
-/
def check_aaa49c3aa5b6_21 : Clause := .ban "在其区域外建设海岸、海洋工程项目的" "" "损害上述区域的环境质量"
theorem rule_aaa49c3aa5b6_21 (f : Key → Fact) :
    evaluate check_aaa49c3aa5b6_21 f = .opposed ↔ Opposed check_aaa49c3aa5b6_21 f :=
  opposed_iff _ _
example : probes check_aaa49c3aa5b6_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第十二条（节选）　燃气工程项目未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_802428894222_12 : Clause := .ban "燃气工程项目未经验收或者验收不合格的" "" "交付使用"
theorem rule_802428894222_12 (f : Key → Fact) :
    evaluate check_802428894222_12 f = .opposed ↔ Opposed check_802428894222_12 f :=
  opposed_iff _ _
example : probes check_802428894222_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二十四条（节选）　燃气用户需要改变管道燃气用途或者扩大用气范围的，应当向管道燃气经营者办理手续。
条件义务
-/
def check_802428894222_24 : Clause := .duty "燃气用户需要改变管道燃气用途或者扩大用气范围的" "" "向管道燃气经营者办理手续"
theorem rule_802428894222_24 (f : Key → Fact) :
    evaluate check_802428894222_24 f = .opposed ↔ Opposed check_802428894222_24 f :=
  opposed_iff _ _
example : probes check_802428894222_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第二十九条（节选）　燃气经营者发现用户违反安全用气规则或者存在安全隐患的，应当书面提出整改要求。
条件义务
-/
def check_802428894222_29 : Clause := .duty "燃气经营者发现用户违反安全用气规则或者存在安全隐患的" "" "书面提出整改要求"
theorem rule_802428894222_29 (f : Key → Fact) :
    evaluate check_802428894222_29 f = .opposed ↔ Opposed check_802428894222_29 f :=
  opposed_iff _ _
example : probes check_802428894222_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十五条（节选）　人民防空工程平时用作停车位的，应当首先满足本物业管理区域业主的需要。
条件义务
-/
def check_8eaa158c8689_75 : Clause := .duty "人民防空工程平时用作停车位的" "" "首先满足本物业管理区域业主的需要"
theorem rule_8eaa158c8689_75 (f : Key → Fact) :
    evaluate check_8eaa158c8689_75 f = .opposed ↔ Opposed check_8eaa158c8689_75 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十六条（节选）　利用物业管理区域内业主共有的道路或者其他场地设置车位的，不得占用消防通道等救援通道。
条件禁止
-/
def check_8eaa158c8689_76 : Clause := .ban "利用物业管理区域内业主共有的道路或者其他场地设置车位的" "" "占用消防通道等救援通道"
theorem rule_8eaa158c8689_76 (f : Key → Fact) :
    evaluate check_8eaa158c8689_76 f = .opposed ↔ Opposed check_8eaa158c8689_76 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_76 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第七十七条（节选）　业主委员会应当将共有部分经营收益单独列账，并将收支情况定期在物业管理区域内公示。
并列义务
-/
def check_8eaa158c8689_77 : Clause := .both "业主委员会" "将共有部分经营收益单独列账" "将收支情况定期在物业管理区域内公示"
theorem rule_8eaa158c8689_77 (f : Key → Fact) :
    evaluate check_8eaa158c8689_77 f = .opposed ↔ Opposed check_8eaa158c8689_77 f :=
  opposed_iff _ _
example : probes check_8eaa158c8689_77 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第六条（节选）　劝阻、制止无效的，应当向有关主管部门报告。
条件义务
-/
def check_c6e3c9b6baa3_6 : Clause := .duty "劝阻、制止无效的" "" "向有关主管部门报告"
theorem rule_c6e3c9b6baa3_6 (f : Key → Fact) :
    evaluate check_c6e3c9b6baa3_6 f = .opposed ↔ Opposed check_c6e3c9b6baa3_6 f :=
  opposed_iff _ _
example : probes check_c6e3c9b6baa3_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市禁止焚烧抛撒丧葬祭奠物品规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017617003a1b4059
原文节选
第十一条（节选）　民政、公安、城市管理、园林和林业、市场监管等部门应当向社会公开受理举报的电话、电子邮箱等，并对收到的举报及时予以核实、处理。
并列义务
-/
def check_c6e3c9b6baa3_11 : Clause := .both "民政、公安、城市管理、园林和林业、市场监管等部门" "向社会公开受理举报的电话、电子邮箱等" "对收到的举报及时予以核实、处理"
theorem rule_c6e3c9b6baa3_11 (f : Key → Fact) :
    evaluate check_c6e3c9b6baa3_11 f = .opposed ↔ Opposed check_c6e3c9b6baa3_11 f :=
  opposed_iff _ _
example : probes check_c6e3c9b6baa3_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第二十二条（节选）　单位应当按照国家、省规定的标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬，并将收入其余部分主要用于研究开发、科技成果转化、知识产权管理、人才引进等工作。
并列义务
-/
def check_ab0717cf7995_22 : Clause := .both "单位" "按照国家、省规定的标准对完成、转化职务科技成果做出重要贡献的人员给予奖励和报酬" "将收入其余部分主要用于研究开发、科技成果转化、知识产权管理、人才引进等工作"
theorem rule_ab0717cf7995_22 (f : Key → Fact) :
    evaluate check_ab0717cf7995_22 f = .opposed ↔ Opposed check_ab0717cf7995_22 f :=
  opposed_iff _ _
example : probes check_ab0717cf7995_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市税收征收协助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03a562ffc
原文节选
第十四条（节选）　人民法院依法拍卖、变卖被执行人财产的，应当协助税务机关依法征收该财产在交易过程中被执行人（纳税人）应缴纳的税款。
条件义务
-/
def check_d320533aa587_14 : Clause := .duty "人民法院依法拍卖、变卖被执行人财产的" "" "协助税务机关依法征收该财产在交易过程中被执行人（纳税人）应缴纳的税款"
theorem rule_d320533aa587_14 (f : Key → Fact) :
    evaluate check_d320533aa587_14 f = .opposed ↔ Opposed check_d320533aa587_14 f :=
  opposed_iff _ _
example : probes check_d320533aa587_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第十八条（节选）　依托社会力量组建的应急救援队伍参与应急救援志愿服务的，市、区(市)人民政府应当予以补助。
条件义务
-/
def check_4cd48f082797_18 : Clause := .duty "依托社会力量组建的应急救援队伍参与应急救援志愿服务的" "市、区(市)人民政府" "予以补助"
theorem rule_4cd48f082797_18 (f : Key → Fact) :
    evaluate check_4cd48f082797_18 f = .opposed ↔ Opposed check_4cd48f082797_18 f :=
  opposed_iff _ _
example : probes check_4cd48f082797_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第二十七条（节选）　发现接报的突发事件不属于自己管辖范围或者超出处置能力范围的，应当立即向市、区(市)人民政府应急管理机构报告。
条件义务
-/
def check_4cd48f082797_27 : Clause := .duty "发现接报的突发事件不属于自己管辖范围或者超出处置能力范围的" "" "立即向市、区(市)人民政府应急管理机构报告"
theorem rule_4cd48f082797_27 (f : Key → Fact) :
    evaluate check_4cd48f082797_27 f = .opposed ↔ Opposed check_4cd48f082797_27 f :=
  opposed_iff _ _
example : probes check_4cd48f082797_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三十三条（节选）　突发事件发生地的区(市)人民政府不能有效应对突发事件的，应当及时报请市人民政府处置。
条件义务
-/
def check_4cd48f082797_33 : Clause := .duty "突发事件发生地的区(市)人民政府不能有效应对突发事件的" "" "及时报请市人民政府处置"
theorem rule_4cd48f082797_33 (f : Key → Fact) :
    evaluate check_4cd48f082797_33 f = .opposed ↔ Opposed check_4cd48f082797_33 f :=
  opposed_iff _ _
example : probes check_4cd48f082797_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第二十九条（节选）　捐赠人匿名或者放弃接受票据的，应当做好票据存档或者相关记录。
条件义务
-/
def check_f178e0000861_29 : Clause := .duty "捐赠人匿名或者放弃接受票据的" "" "做好票据存档或者相关记录"
theorem rule_f178e0000861_29 (f : Key → Fact) :
    evaluate check_f178e0000861_29 f = .opposed ↔ Opposed check_f178e0000861_29 f :=
  opposed_iff _ _
example : probes check_f178e0000861_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第五条（节选）　行业主管部门应当做好本行业职业教育业务指导工作，并做好主管职业学校的管理工作。
并列义务
-/
def check_7b4a8b7eb0a5_5 : Clause := .both "行业主管部门" "做好本行业职业教育业务指导工作" "做好主管职业学校的管理工作"
theorem rule_7b4a8b7eb0a5_5 (f : Key → Fact) :
    evaluate check_7b4a8b7eb0a5_5 f = .opposed ↔ Opposed check_7b4a8b7eb0a5_5 f :=
  opposed_iff _ _
example : probes check_7b4a8b7eb0a5_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第十七条（节选）　教育、人力资源社会保障部门应当制定职业学校教师培训规划，并纳入教师队伍建设总体规划。
并列义务
-/
def check_7b4a8b7eb0a5_17 : Clause := .both "教育、人力资源社会保障部门" "制定职业学校教师培训规划" "纳入教师队伍建设总体规划"
theorem rule_7b4a8b7eb0a5_17 (f : Key → Fact) :
    evaluate check_7b4a8b7eb0a5_17 f = .opposed ↔ Opposed check_7b4a8b7eb0a5_17 f :=
  opposed_iff _ _
example : probes check_7b4a8b7eb0a5_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十条（节选）　职业学校安排教师和管理人员担任班主任的，应当支付相应津贴。
条件义务
-/
def check_7b4a8b7eb0a5_20 : Clause := .duty "职业学校安排教师和管理人员担任班主任的" "" "支付相应津贴"
theorem rule_7b4a8b7eb0a5_20 (f : Key → Fact) :
    evaluate check_7b4a8b7eb0a5_20 f = .opposed ↔ Opposed check_7b4a8b7eb0a5_20 f :=
  opposed_iff _ _
example : probes check_7b4a8b7eb0a5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第三十二条（节选）　涉及企业事业单位及其他组织商业秘密、技术秘密的，应当确定保密义务。
条件义务
-/
def check_7b4a8b7eb0a5_32 : Clause := .duty "涉及企业事业单位及其他组织商业秘密、技术秘密的" "" "确定保密义务"
theorem rule_7b4a8b7eb0a5_32 (f : Key → Fact) :
    evaluate check_7b4a8b7eb0a5_32 f = .opposed ↔ Opposed check_7b4a8b7eb0a5_32 f :=
  opposed_iff _ _
example : probes check_7b4a8b7eb0a5_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市胶州湾保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02354862c571c
原文节选
第十二条（节选）　胶州湾保护工作涉及事项管理职责不清的，市人民政府应当及时予以明确。
条件义务
-/
def check_d42550b1628a_12 : Clause := .duty "胶州湾保护工作涉及事项管理职责不清的" "市人民政府" "及时予以明确"
theorem rule_d42550b1628a_12 (f : Key → Fact) :
    evaluate check_d42550b1628a_12 f = .opposed ↔ Opposed check_d42550b1628a_12 f :=
  opposed_iff _ _
example : probes check_d42550b1628a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第十四条（节选）　轨道交通建设需要临时占用地表、地下、地上空间或者在轨道交通出入口周边设置导向标志的，有关单位和个人应当提供必要的便利。
条件义务
-/
def check_b80a31a8a63a_14 : Clause := .duty "轨道交通建设需要临时占用地表、地下、地上空间或者在轨道交通出入口周边设置导向标志的" "有关单位和个人" "提供必要的便利"
theorem rule_b80a31a8a63a_14 (f : Key → Fact) :
    evaluate check_b80a31a8a63a_14 f = .opposed ↔ Opposed check_b80a31a8a63a_14 f :=
  opposed_iff _ _
example : probes check_b80a31a8a63a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第三十六条（节选）　评估认为影响运营安全的，作业单位应当立即采取措施消除影响。
条件义务
-/
def check_b80a31a8a63a_36 : Clause := .duty "评估认为影响运营安全的" "作业单位" "立即采取措施消除影响"
theorem rule_b80a31a8a63a_36 (f : Key → Fact) :
    evaluate check_b80a31a8a63a_36 f = .opposed ↔ Opposed check_b80a31a8a63a_36 f :=
  opposed_iff _ _
example : probes check_b80a31a8a63a_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
