import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十条（节选）　取水单位和个人取用地下水量达到省人民政府水行政主管部门规定的取水规模以上的，应当安装地下水取水在线计量设施，并将计量数据实时传输到有管理权限的水行政主管部门。
条件下的两项义务
-/
def check_1df3539796b1_20 : Branch := ⟨.dd, "取水单位和个人取用地下水量达到省人民政府水行政主管部门规定的取水规模以上的", "", "安装地下水取水在线计量设施", "将计量数据实时传输到有管理权限的水行政主管部门"⟩
theorem rule_1df3539796b1_20 (e) :
    evaluate check_1df3539796b1_20 e = .opposed ↔ Violated check_1df3539796b1_20 e :=
  conflict_iff _ _
example : tests check_1df3539796b1_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十二条（节选）　达到省人民政府水行政主管部门规定的取水规模以上的，应当安装取水和回灌在线计量设施，并将计量数据实时传输到有管理权限的水行政主管部门。
条件下的两项义务
-/
def check_1df3539796b1_22 : Branch := ⟨.dd, "达到省人民政府水行政主管部门规定的取水规模以上的", "", "安装取水和回灌在线计量设施", "将计量数据实时传输到有管理权限的水行政主管部门"⟩
theorem rule_1df3539796b1_22 (e) :
    evaluate check_1df3539796b1_22 e = .opposed ↔ Violated check_1df3539796b1_22 e :=
  conflict_iff _ _
example : tests check_1df3539796b1_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第二十二条（节选）　因建设或者其他特殊需要临时占用城市绿化用地的，应当经城市绿化行政主管部门同意，并按照有关规定办理临时用地手续。
条件下的两项义务
-/
def check_5a6c76bd6ca1_22 : Branch := ⟨.dd, "因建设或者其他特殊需要临时占用城市绿化用地的", "", "经城市绿化行政主管部门同意", "按照有关规定办理临时用地手续"⟩
theorem rule_5a6c76bd6ca1_22 (e) :
    evaluate check_5a6c76bd6ca1_22 e = .opposed ↔ Violated check_5a6c76bd6ca1_22 e :=
  conflict_iff _ _
example : tests check_5a6c76bd6ca1_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十四条（节选）　在场地内堆存的，应当采用密闭式防尘网（布）遮盖或其他表面固化措施。
分句条件义务
-/
def check_6f8457095d3f_24 : Branch := ⟨.d, "在场地内堆存的", "", "采用密闭式防尘网（布）遮盖或其他表面固化措施", ""⟩
theorem rule_6f8457095d3f_24 (e) :
    evaluate check_6f8457095d3f_24 e = .opposed ↔ Violated check_6f8457095d3f_24 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十五条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。
条件下的两项义务
-/
def check_6f8457095d3f_25 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治扬尘污染"⟩
theorem rule_6f8457095d3f_25 (e) :
    evaluate check_6f8457095d3f_25 e = .opposed ↔ Violated check_6f8457095d3f_25 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十七条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_6f8457095d3f_27 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_6f8457095d3f_27 (e) :
    evaluate check_6f8457095d3f_27 e = .opposed ↔ Violated check_6f8457095d3f_27 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十二条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_6f8457095d3f_32 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_6f8457095d3f_32 (e) :
    evaluate check_6f8457095d3f_32 e = .opposed ↔ Violated check_6f8457095d3f_32 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十四条（节选）　城市人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_6f8457095d3f_44 : Branch := ⟨.dd, "城市人民政府每年在向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_6f8457095d3f_44 (e) :
    evaluate check_6f8457095d3f_44 e = .opposed ↔ Violated check_6f8457095d3f_44 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十九条（节选）　预警信息发布后，市、县（区）人民政府及其有关部门应当通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_6f8457095d3f_49 : Branch := ⟨.d, "预警信息发布后", "市、县（区）人民政府及其有关部门", "通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_6f8457095d3f_49 (e) :
    evaluate check_6f8457095d3f_49 e = .opposed ↔ Violated check_6f8457095d3f_49 e :=
  conflict_iff _ _
example : tests check_6f8457095d3f_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第十一条（节选）　因国家利益、社会公共利益确需改变政策承诺的，应当依照法定权限和程序进行，并依法对市场主体受到的损失予以补偿。
条件下的两项义务
-/
def check_409d5a319aa2_11 : Branch := ⟨.dd, "因国家利益、社会公共利益确需改变政策承诺的", "", "依照法定权限和程序进行", "依法对市场主体受到的损失予以补偿"⟩
theorem rule_409d5a319aa2_11 (e) :
    evaluate check_409d5a319aa2_11 e = .opposed ↔ Violated check_409d5a319aa2_11 e :=
  conflict_iff _ _
example : tests check_409d5a319aa2_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第五十一条（节选）　信用服务机构不得通过虚假宣传、承诺提高评价等级等方式承揽业务，不得对信用主体进行恶意评级评价。
两项禁止
-/
def check_409d5a319aa2_51 : Branch := ⟨.bb, "", "信用服务机构", "通过虚假宣传、承诺提高评价等级等方式承揽业务", "对信用主体进行恶意评级评价"⟩
theorem rule_409d5a319aa2_51 (e) :
    evaluate check_409d5a319aa2_51 e = .opposed ↔ Violated check_409d5a319aa2_51 e :=
  conflict_iff _ _
example : tests check_409d5a319aa2_51 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
