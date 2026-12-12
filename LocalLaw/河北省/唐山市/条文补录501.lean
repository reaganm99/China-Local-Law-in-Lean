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

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第九条（节选）　对跨县级行政区域且适宜进行整体利用的旅游资源进行开发建设时，应当由市人民政府组织编制或者由相关县级人民政府协商编制统一的旅游发展规划。
阶段义务
-/
def check_7d91180beef9_9 : Clause := .duty "对跨县级行政区域且适宜进行整体利用的旅游资源进行开发建设时" "" "由市人民政府组织编制或者由相关县级人民政府协商编制统一的旅游发展规划"
theorem rule_7d91180beef9_9 (f : Key → Fact) :
    evaluate check_7d91180beef9_9 f = .opposed ↔ Opposed check_7d91180beef9_9 f :=
  opposed_iff _ _
example : probes check_7d91180beef9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十八条（节选）　农村公路建设项目开工前，项目建设单位应当按照批准权限取得施工许可后方可施工。
阶段义务
-/
def check_ac3e881e7463_18 : Clause := .duty "农村公路建设项目开工前" "项目建设单位" "按照批准权限取得施工许可后方可施工"
theorem rule_ac3e881e7463_18 (f : Key → Fact) :
    evaluate check_ac3e881e7463_18 f = .opposed ↔ Opposed check_ac3e881e7463_18 f :=
  opposed_iff _ _
example : probes check_ac3e881e7463_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第二十六条（节选）　农村公路养护作业人员养护作业时，应当穿着统一的安全标志服。
阶段义务
-/
def check_ac3e881e7463_26 : Clause := .duty "农村公路养护作业人员养护作业时" "" "穿着统一的安全标志服"
theorem rule_ac3e881e7463_26 (f : Key → Fact) :
    evaluate check_ac3e881e7463_26 f = .opposed ↔ Opposed check_ac3e881e7463_26 f :=
  opposed_iff _ _
example : probes check_ac3e881e7463_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第三十六条（节选）　未经依法批准，任何单位和个人不得擅自在农村公路上设置路卡、路障或者收取费用、罚款和拦截车辆。
批准或同意等前提
-/
def check_ac3e881e7463_36 : Clause := .ban "未经依法批准" "任何单位和个人" "擅自在农村公路上设置路卡、路障或者收取费用、罚款和拦截车辆"
theorem rule_ac3e881e7463_36 (f : Key → Fact) :
    evaluate check_ac3e881e7463_36 f = .opposed ↔ Opposed check_ac3e881e7463_36 f :=
  opposed_iff _ _
example : probes check_ac3e881e7463_36 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第五条（节选）　未经批准，任何单位和个人不得擅自命名、更改地名。
批准或同意等前提
-/
def check_314aa3062457_5 : Clause := .ban "未经批准" "任何单位和个人" "擅自命名、更改地名"
theorem rule_314aa3062457_5 (f : Key → Fact) :
    evaluate check_314aa3062457_5 f = .opposed ↔ Opposed check_314aa3062457_5 f :=
  opposed_iff _ _
example : probes check_314aa3062457_5 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第四十四条（节选）　国有土地依法转让时，应当附具原规划条件。
阶段义务
-/
def check_67ab0d795a1d_44 : Clause := .duty "国有土地依法转让时" "" "附具原规划条件"
theorem rule_67ab0d795a1d_44 (f : Key → Fact) :
    evaluate check_67ab0d795a1d_44 f = .opposed ↔ Opposed check_67ab0d795a1d_44 f :=
  opposed_iff _ _
example : probes check_67ab0d795a1d_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第十三条（节选）　自然资源和规划行政主管部门在编制城市控制性详细规划时，应当对城市供水管网及其附属设施建设做出统一安排。
阶段义务
-/
def check_8f7c494d0a49_13 : Clause := .duty "自然资源和规划行政主管部门在编制城市控制性详细规划时" "" "对城市供水管网及其附属设施建设做出统一安排"
theorem rule_8f7c494d0a49_13 (f : Key → Fact) :
    evaluate check_8f7c494d0a49_13 f = .opposed ↔ Opposed check_8f7c494d0a49_13 f :=
  opposed_iff _ _
example : probes check_8f7c494d0a49_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第三十八条（节选）　供水单位在抢修或者维修城市供水设施时，应当对现场采取必要的防护措施。
阶段义务
-/
def check_8f7c494d0a49_38 : Clause := .duty "供水单位在抢修或者维修城市供水设施时" "" "对现场采取必要的防护措施"
theorem rule_8f7c494d0a49_38 (f : Key → Fact) :
    evaluate check_8f7c494d0a49_38 f = .opposed ↔ Opposed check_8f7c494d0a49_38 f :=
  opposed_iff _ _
example : probes check_8f7c494d0a49_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十条（节选）　验收合格后，建设单位应当按照规定及时将有关档案资料移交城市建设档案馆。
阶段义务
-/
def check_935e61382b9c_10 : Clause := .duty "验收合格后" "建设单位" "按照规定及时将有关档案资料移交城市建设档案馆"
theorem rule_935e61382b9c_10 (f : Key → Fact) :
    evaluate check_935e61382b9c_10 f = .opposed ↔ Opposed check_935e61382b9c_10 f :=
  opposed_iff _ _
example : probes check_935e61382b9c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第十八条（节选）　掘路工程经验收合格后，道路养护维修单位或者产权单位应当及时恢复路面。
阶段义务
-/
def check_935e61382b9c_18 : Clause := .duty "掘路工程经验收合格后" "道路养护维修单位或者产权单位" "及时恢复路面"
theorem rule_935e61382b9c_18 (f : Key → Fact) :
    evaluate check_935e61382b9c_18 f = .opposed ↔ Opposed check_935e61382b9c_18 f :=
  opposed_iff _ _
example : probes check_935e61382b9c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十六条（节选）　房地产中介服务机构和个体工商户接受业务委托时，应当与委托人签订书面房地产中介服务合同并归档备查。
阶段义务
-/
def check_988c0010ec3c_46 : Clause := .duty "房地产中介服务机构和个体工商户接受业务委托时" "" "与委托人签订书面房地产中介服务合同并归档备查"
theorem rule_988c0010ec3c_46 (f : Key → Fact) :
    evaluate check_988c0010ec3c_46 f = .opposed ↔ Opposed check_988c0010ec3c_46 f :=
  opposed_iff _ _
example : probes check_988c0010ec3c_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第八条（节选）　各单位的建设工程、科学技术研究、技术改造和重要设备开箱等项目验收、鉴定时，应当有本单位主管档案工作的人员参加。
阶段义务
-/
def check_1ee9238dac74_8 : Clause := .duty "各单位的建设工程、科学技术研究、技术改造和重要设备开箱等项目验收、鉴定时" "" "有本单位主管档案工作的人员参加"
theorem rule_1ee9238dac74_8 (f : Key → Fact) :
    evaluate check_1ee9238dac74_8 f = .opposed ↔ Opposed check_1ee9238dac74_8 f :=
  opposed_iff _ _
example : probes check_1ee9238dac74_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第十条（节选）　各单位在向综合档案馆移交档案时，应当同时移交检索工具以及本单位的编研材料、报刊等资料。
阶段义务
-/
def check_1ee9238dac74_10 : Clause := .duty "各单位在向综合档案馆移交档案时" "" "同时移交检索工具以及本单位的编研材料、报刊等资料"
theorem rule_1ee9238dac74_10 (f : Key → Fact) :
    evaluate check_1ee9238dac74_10 f = .opposed ↔ Opposed check_1ee9238dac74_10 f :=
  opposed_iff _ _
example : probes check_1ee9238dac74_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第二十一条（节选）　单位和个人利用档案时，不得圈划、涂改、描摹、伪造、损毁、丢失和擅自复制。
阶段禁止
-/
def check_1ee9238dac74_21 : Clause := .ban "单位和个人利用档案时" "" "圈划、涂改、描摹、伪造、损毁、丢失和擅自复制"
theorem rule_1ee9238dac74_21 (f : Key → Fact) :
    evaluate check_1ee9238dac74_21 f = .opposed ↔ Opposed check_1ee9238dac74_21 f :=
  opposed_iff _ _
example : probes check_1ee9238dac74_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第九条（节选）　沿河城镇在编制城镇建设发展规划时，应当事先征求县级以上人民政府水行政主管部门的意见。
阶段义务
-/
def check_1e9999bb8be1_9 : Clause := .duty "沿河城镇在编制城镇建设发展规划时" "" "事先征求县级以上人民政府水行政主管部门的意见"
theorem rule_1e9999bb8be1_9 (f : Key → Fact) :
    evaluate check_1e9999bb8be1_9 f = .opposed ↔ Opposed check_1e9999bb8be1_9 f :=
  opposed_iff _ _
example : probes check_1e9999bb8be1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第十一条（节选）　相关行政审批部门在办理有关手续过程中，应当征求市海洋口岸和港航行政管理部门意见。
阶段义务
-/
def check_931d96bd138a_11 : Clause := .duty "相关行政审批部门在办理有关手续过程中" "" "征求市海洋口岸和港航行政管理部门意见"
theorem rule_931d96bd138a_11 (f : Key → Fact) :
    evaluate check_931d96bd138a_11 f = .opposed ↔ Opposed check_931d96bd138a_11 f :=
  opposed_iff _ _
example : probes check_931d96bd138a_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十五条（节选）　港口经营人发生生产安全事故后，事故现场有关人员应当立即如实报告本单位负责人。
阶段义务
-/
def check_931d96bd138a_35 : Clause := .duty "港口经营人发生生产安全事故后" "事故现场有关人员" "立即如实报告本单位负责人"
theorem rule_931d96bd138a_35 (f : Key → Fact) :
    evaluate check_931d96bd138a_35 f = .opposed ↔ Opposed check_931d96bd138a_35 f :=
  opposed_iff _ _
example : probes check_931d96bd138a_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第二十六条（节选）　不享受免费用血待遇的公民在临床用血时，医疗机构应当按照国家规定的项目和标准收取血液的采集、储存、分离、检验等费用。
阶段义务
-/
def check_effd397e1e1c_26 : Clause := .duty "不享受免费用血待遇的公民在临床用血时" "医疗机构" "按照国家规定的项目和标准收取血液的采集、储存、分离、检验等费用"
theorem rule_effd397e1e1c_26 (f : Key → Fact) :
    evaluate check_effd397e1e1c_26 f = .opposed ↔ Opposed check_effd397e1e1c_26 f :=
  opposed_iff _ _
example : probes check_effd397e1e1c_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十四条（节选）　建筑施工企业施工时，应当采取措施防止粉尘、噪声、振动等对周围环境的污染和危害。
阶段义务
-/
def check_f9474c35c808_34 : Clause := .duty "建筑施工企业施工时" "" "采取措施防止粉尘、噪声、振动等对周围环境的污染和危害"
theorem rule_f9474c35c808_34 (f : Key → Fact) :
    evaluate check_f9474c35c808_34 f = .opposed ↔ Opposed check_f9474c35c808_34 f :=
  opposed_iff _ _
example : probes check_f9474c35c808_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十三条（节选）　失信行为经认定后，应当将失信信息记入信用档案。
阶段义务
-/
def check_a34b40b41280_23 : Clause := .duty "失信行为经认定后" "" "将失信信息记入信用档案"
theorem rule_a34b40b41280_23 (f : Key → Fact) :
    evaluate check_a34b40b41280_23 f = .opposed ↔ Opposed check_a34b40b41280_23 f :=
  opposed_iff _ _
example : probes check_a34b40b41280_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四十五条（节选）　公共信用信息提供主体在认定失信行为时，应当同时告知信用主体信用修复的条件和程序。
阶段义务
-/
def check_a34b40b41280_45 : Clause := .duty "公共信用信息提供主体在认定失信行为时" "" "同时告知信用主体信用修复的条件和程序"
theorem rule_a34b40b41280_45 (f : Key → Fact) :
    evaluate check_a34b40b41280_45 f = .opposed ↔ Opposed check_a34b40b41280_45 f :=
  opposed_iff _ _
example : probes check_a34b40b41280_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第十五条（节选）　未经批准，任何单位和个人不得擅自取用地下水。
批准或同意等前提
-/
def check_70c5c3eef338_15 : Clause := .ban "未经批准" "任何单位和个人" "擅自取用地下水"
theorem rule_70c5c3eef338_15 (f : Key → Fact) :
    evaluate check_70c5c3eef338_15 f = .opposed ↔ Opposed check_70c5c3eef338_15 f :=
  opposed_iff _ _
example : probes check_70c5c3eef338_15 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十三条（节选）　专用地震监测台网和强震动监测设施建设工程开工前，建设单位应当将专用地震监测台网和强震动监测设施的有关技术方案报送市人民政府地震工作主管部门。
阶段义务
-/
def check_514c960d3cd1_13 : Clause := .duty "专用地震监测台网和强震动监测设施建设工程开工前" "建设单位" "将专用地震监测台网和强震动监测设施的有关技术方案报送市人民政府地震工作主管部门"
theorem rule_514c960d3cd1_13 (f : Key → Fact) :
    evaluate check_514c960d3cd1_13 f = .opposed ↔ Opposed check_514c960d3cd1_13 f :=
  opposed_iff _ _
example : probes check_514c960d3cd1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第十八条（节选）　地震工作主管部门接到报告后，应当进行登记、调查、核实。
阶段义务
-/
def check_514c960d3cd1_18 : Clause := .duty "地震工作主管部门接到报告后" "" "进行登记、调查、核实"
theorem rule_514c960d3cd1_18 (f : Key → Fact) :
    evaluate check_514c960d3cd1_18 f = .opposed ↔ Opposed check_514c960d3cd1_18 f :=
  opposed_iff _ _
example : probes check_514c960d3cd1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第三十九条（节选）　地震灾害发生后，市抗震救灾指挥机构应当统一、准确、及时地向社会发布震情、灾情和抗震救灾动态信息。
阶段义务
-/
def check_514c960d3cd1_39 : Clause := .duty "地震灾害发生后" "市抗震救灾指挥机构" "统一、准确、及时地向社会发布震情、灾情和抗震救灾动态信息"
theorem rule_514c960d3cd1_39 (f : Key → Fact) :
    evaluate check_514c960d3cd1_39 f = .opposed ↔ Opposed check_514c960d3cd1_39 f :=
  opposed_iff _ _
example : probes check_514c960d3cd1_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十五条（节选）　供水主管部门接到报告后，应当通报生态环境、卫生健康、水利等部门。
阶段义务
-/
def check_481b91635ff2_25 : Clause := .duty "供水主管部门接到报告后" "" "通报生态环境、卫生健康、水利等部门"
theorem rule_481b91635ff2_25 (f : Key → Fact) :
    evaluate check_481b91635ff2_25 f = .opposed ↔ Opposed check_481b91635ff2_25 f :=
  opposed_iff _ _
example : probes check_481b91635ff2_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
