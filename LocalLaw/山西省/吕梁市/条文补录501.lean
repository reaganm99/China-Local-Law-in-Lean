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

/- 《吕梁市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea6a615f5d0c
原文节选
第二十二条（节选）　行政审批部门组织中小学校、幼儿园建设工程联合验收时，应当通知教育主管部门参加。
阶段义务
-/
def check_937947e8bcaf_22 : Clause := .duty "行政审批部门组织中小学校、幼儿园建设工程联合验收时" "" "通知教育主管部门参加"
theorem rule_937947e8bcaf_22 (f : Key → Fact) :
    evaluate check_937947e8bcaf_22 f = .opposed ↔ Opposed check_937947e8bcaf_22 f :=
  opposed_iff _ _
example : probes check_937947e8bcaf_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三十条（节选）　新建住宅出售时，建设单位应当将前期物业服务合同作为商品房买卖合同的附件。
阶段义务
-/
def check_704841aea4cf_30 : Clause := .duty "新建住宅出售时" "建设单位" "将前期物业服务合同作为商品房买卖合同的附件"
theorem rule_704841aea4cf_30 (f : Key → Fact) :
    evaluate check_704841aea4cf_30 f = .opposed ↔ Opposed check_704841aea4cf_30 f :=
  opposed_iff _ _
example : probes check_704841aea4cf_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十五条（节选）　规划建设城市绿地、广场、公园等公共活动场所时，应当根据项目规模和周边停车需求同步规划建设地下公共停车设施。
阶段义务
-/
def check_c0ab153d938a_15 : Clause := .duty "规划建设城市绿地、广场、公园等公共活动场所时" "" "根据项目规模和周边停车需求同步规划建设地下公共停车设施"
theorem rule_c0ab153d938a_15 (f : Key → Fact) :
    evaluate check_c0ab153d938a_15 f = .opposed ↔ Opposed check_c0ab153d938a_15 f :=
  opposed_iff _ _
example : probes check_c0ab153d938a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市停车条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860afb14fd391a
原文节选
第十八条（节选）　建筑物配建停车设施和公共停车设施建设工程竣工验收时，行政审批主管部门应当通知城市管理部门和公安机关交通管理部门参加。
阶段义务
-/
def check_c0ab153d938a_18 : Clause := .duty "建筑物配建停车设施和公共停车设施建设工程竣工验收时" "行政审批主管部门" "通知城市管理部门和公安机关交通管理部门参加"
theorem rule_c0ab153d938a_18 (f : Key → Fact) :
    evaluate check_c0ab153d938a_18 f = .opposed ↔ Opposed check_c0ab153d938a_18 f :=
  opposed_iff _ _
example : probes check_c0ab153d938a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860af34f0e2973
原文节选
第十四条（节选）　建设城市快速路、主次干道时，应当种植行道树。
阶段义务
-/
def check_a7dab256e405_14 : Clause := .duty "建设城市快速路、主次干道时" "" "种植行道树"
theorem rule_a7dab256e405_14 (f : Key → Fact) :
    evaluate check_a7dab256e405_14 f = .opposed ↔ Opposed check_a7dab256e405_14 f :=
  opposed_iff _ _
example : probes check_a7dab256e405_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e05201995a6097dc2f77
原文节选
第十一条（节选）　未成年人或者其他不具备完全民事行为能力的自然人参加志愿服务活动前，应当征得监护人同意。
阶段义务
-/
def check_7909668449e0_11 : Clause := .duty "未成年人或者其他不具备完全民事行为能力的自然人参加志愿服务活动前" "" "征得监护人同意"
theorem rule_7909668449e0_11 (f : Key → Fact) :
    evaluate check_7909668449e0_11 f = .opposed ↔ Opposed check_7909668449e0_11 f :=
  opposed_iff _ _
example : probes check_7909668449e0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第二十条（节选）　违法建设当事人收到限期拆除决定后，应当在决定载明的期限内自行拆除违法建设工程。
阶段义务
-/
def check_100b8614b602_20 : Clause := .duty "违法建设当事人收到限期拆除决定后" "" "在决定载明的期限内自行拆除违法建设工程"
theorem rule_100b8614b602_20 (f : Key → Fact) :
    evaluate check_100b8614b602_20 f = .opposed ↔ Opposed check_100b8614b602_20 f :=
  opposed_iff _ _
example : probes check_100b8614b602_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第二十七条（节选）　未经原批准机关同意，任何单位或者个人不得启用已封闭的矿井和取水工程。
批准或同意等前提
-/
def check_df5ebb7a5476_27 : Clause := .ban "未经原批准机关同意" "任何单位或者个人" "启用已封闭的矿井和取水工程"
theorem rule_df5ebb7a5476_27 (f : Key → Fact) :
    evaluate check_df5ebb7a5476_27 f = .opposed ↔ Opposed check_df5ebb7a5476_27 f :=
  opposed_iff _ _
example : probes check_df5ebb7a5476_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十八条（节选）　生产建设项目停工、停产期间，生产建设单位应当对已经形成的路堤、堑坡、施工场地、材料堆场、堆土弃渣、施工道路等采取水土流失防治措施。
阶段义务
-/
def check_c433522ff25f_28 : Clause := .duty "生产建设项目停工、停产期间" "生产建设单位" "对已经形成的路堤、堑坡、施工场地、材料堆场、堆土弃渣、施工道路等采取水土流失防治措施"
theorem rule_c433522ff25f_28 (f : Key → Fact) :
    evaluate check_c433522ff25f_28 f = .opposed ↔ Opposed check_c433522ff25f_28 f :=
  opposed_iff _ _
example : probes check_c433522ff25f_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第二十条（节选）　市级、县级河道具体管理范围公布前，应当报上一级人民政府水行政主管部门备案。
阶段义务
-/
def check_18b4a453138b_20 : Clause := .duty "市级、县级河道具体管理范围公布前" "" "报上一级人民政府水行政主管部门备案"
theorem rule_18b4a453138b_20 (f : Key → Fact) :
    evaluate check_18b4a453138b_20 f = .opposed ↔ Opposed check_18b4a453138b_20 f :=
  opposed_iff _ _
example : probes check_18b4a453138b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十五条（节选）　涉河建设项目竣工验收时，应当有市、县(市、区)人民政府水行政主管部门参加。
阶段义务
-/
def check_18b4a453138b_35 : Clause := .duty "涉河建设项目竣工验收时" "" "有市、县(市、区)人民政府水行政主管部门参加"
theorem rule_18b4a453138b_35 (f : Key → Fact) :
    evaluate check_18b4a453138b_35 f = .opposed ↔ Opposed check_18b4a453138b_35 f :=
  opposed_iff _ _
example : probes check_18b4a453138b_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第十六条（节选）　公安机关交通管理部门在办理注册登记时，应当对电动自行车所有人进行道路交通安全教育。
阶段义务
-/
def check_a5576143d476_16 : Clause := .duty "公安机关交通管理部门在办理注册登记时" "" "对电动自行车所有人进行道路交通安全教育"
theorem rule_a5576143d476_16 (f : Key → Fact) :
    evaluate check_a5576143d476_16 f = .opposed ↔ Opposed check_a5576143d476_16 f :=
  opposed_iff _ _
example : probes check_a5576143d476_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《吕梁市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bea74b0df5dbb
原文节选
第十四条（节选）　新建、改建、扩建供热工程竣工验收时，行政审批部门应当通知供热行政主管部门参加。
阶段义务
-/
def check_a3c4bd92e616_14 : Clause := .duty "新建、改建、扩建供热工程竣工验收时" "行政审批部门" "通知供热行政主管部门参加"
theorem rule_a3c4bd92e616_14 (f : Key → Fact) :
    evaluate check_a3c4bd92e616_14 f = .opposed ↔ Opposed check_a3c4bd92e616_14 f :=
  opposed_iff _ _
example : probes check_a3c4bd92e616_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
