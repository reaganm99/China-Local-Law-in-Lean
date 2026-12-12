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

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_db41dffc243e_7 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_db41dffc243e_7 (f : Key → Fact) :
    evaluate check_db41dffc243e_7 f = .opposed ↔ Opposed check_db41dffc243e_7 f :=
  opposed_iff _ _
example : probes check_db41dffc243e_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcf466ed8
原文节选
第十六条（节选）　对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的，应当向有关专门委员会或者常务委员会有关工作机构反馈。
条件义务
-/
def check_db41dffc243e_16 : Clause := .duty "对有关专门委员会或者常务委员会有关工作机构的重要的审查意见没有采纳的" "" "向有关专门委员会或者常务委员会有关工作机构反馈"
theorem rule_db41dffc243e_16 (f : Key → Fact) :
    evaluate check_db41dffc243e_16 f = .opposed ↔ Opposed check_db41dffc243e_16 f :=
  opposed_iff _ _
example : probes check_db41dffc243e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第十二条（节选）　养犬人变更住所、联系方式等信息的，应当在三十日内办理变更登记手续。
条件义务
-/
def check_eca105f5abf1_12 : Clause := .duty "养犬人变更住所、联系方式等信息的" "" "在三十日内办理变更登记手续"
theorem rule_eca105f5abf1_12 (f : Key → Fact) :
    evaluate check_eca105f5abf1_12 f = .opposed ↔ Opposed check_eca105f5abf1_12 f :=
  opposed_iff _ _
example : probes check_eca105f5abf1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第十八条（节选）　犬只禁入场所管理者对携带犬只进入的，应当及时劝阻。
条件义务
-/
def check_eca105f5abf1_18 : Clause := .duty "犬只禁入场所管理者对携带犬只进入的" "" "及时劝阻"
theorem rule_eca105f5abf1_18 (f : Key → Fact) :
    evaluate check_eca105f5abf1_18 f = .opposed ↔ Opposed check_eca105f5abf1_18 f :=
  opposed_iff _ _
example : probes check_eca105f5abf1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二十三条（节选）　养犬人领回犬只的，应当按照规定承担犬只在收容场所发生的饲养等费用。
条件义务
-/
def check_eca105f5abf1_23 : Clause := .duty "养犬人领回犬只的" "" "按照规定承担犬只在收容场所发生的饲养等费用"
theorem rule_eca105f5abf1_23 (f : Key → Fact) :
    evaluate check_eca105f5abf1_23 f = .opposed ↔ Opposed check_eca105f5abf1_23 f :=
  opposed_iff _ _
example : probes check_eca105f5abf1_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc62cd7240899
原文节选
第二十六条（节选）　从事犬只销售、诊疗、护理、展览、训练等经营活动的，应当依法办理登记、防疫、检疫等相关手续。
条件义务
-/
def check_eca105f5abf1_26 : Clause := .duty "从事犬只销售、诊疗、护理、展览、训练等经营活动的" "" "依法办理登记、防疫、检疫等相关手续"
theorem rule_eca105f5abf1_26 (f : Key → Fact) :
    evaluate check_eca105f5abf1_26 f = .opposed ↔ Opposed check_eca105f5abf1_26 f :=
  opposed_iff _ _
example : probes check_eca105f5abf1_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第七条（节选）　城市绿化行政主管部门和其他有关部门应当公布投诉举报方式、处理流程和期限，并及时将处理结果告知投诉举报人。
并列义务
-/
def check_82f56865cb01_7 : Clause := .both "城市绿化行政主管部门和其他有关部门" "公布投诉举报方式、处理流程和期限" "及时将处理结果告知投诉举报人"
theorem rule_82f56865cb01_7 (f : Key → Fact) :
    evaluate check_82f56865cb01_7 f = .opposed ↔ Opposed check_82f56865cb01_7 f :=
  opposed_iff _ _
example : probes check_82f56865cb01_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第九条（节选）　因调整城市绿线而减少绿地的，应当就近补足。
条件义务
-/
def check_82f56865cb01_9 : Clause := .duty "因调整城市绿线而减少绿地的" "" "就近补足"
theorem rule_82f56865cb01_9 (f : Key → Fact) :
    evaluate check_82f56865cb01_9 f = .opposed ↔ Opposed check_82f56865cb01_9 f :=
  opposed_iff _ _
example : probes check_82f56865cb01_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b848d1c31536e
原文节选
第十五条（节选）　城市公共建筑物、高架道路、桥梁、轨道交通等公共基础设施具备立体绿化条件的，应当实施立体绿化。
条件义务
-/
def check_82f56865cb01_15 : Clause := .duty "城市公共建筑物、高架道路、桥梁、轨道交通等公共基础设施具备立体绿化条件的" "" "实施立体绿化"
theorem rule_82f56865cb01_15 (f : Key → Fact) :
    evaluate check_82f56865cb01_15 f = .opposed ↔ Opposed check_82f56865cb01_15 f :=
  opposed_iff _ _
example : probes check_82f56865cb01_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a1ee201356b
原文节选
第二十一条（节选）　海绵城市设施竣工验收合格的，应当及时移交运行维护单位。
条件义务
-/
def check_f5a665315370_21 : Clause := .duty "海绵城市设施竣工验收合格的" "" "及时移交运行维护单位"
theorem rule_f5a665315370_21 (f : Key → Fact) :
    evaluate check_f5a665315370_21 f = .opposed ↔ Opposed check_f5a665315370_21 f :=
  opposed_iff _ _
example : probes check_f5a665315370_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第十六条（节选）　业主委员会应当建立印章管理规定，并指定专人保管印章。
并列义务
-/
def check_f884e4c798b8_16 : Clause := .both "业主委员会" "建立印章管理规定" "指定专人保管印章"
theorem rule_f884e4c798b8_16 (f : Key → Fact) :
    evaluate check_f884e4c798b8_16 f = .opposed ↔ Opposed check_f884e4c798b8_16 f :=
  opposed_iff _ _
example : probes check_f884e4c798b8_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第三十八条（节选）　按照法律法规规章的规定需要批准的，应当依法办理批准手续。
条件义务
-/
def check_f884e4c798b8_38 : Clause := .duty "按照法律法规规章的规定需要批准的" "" "依法办理批准手续"
theorem rule_f884e4c798b8_38 (f : Key → Fact) :
    evaluate check_f884e4c798b8_38 f = .opposed ↔ Opposed check_f884e4c798b8_38 f :=
  opposed_iff _ _
example : probes check_f884e4c798b8_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560d6fdb37ed8
原文节选
第四十一条（节选）　占用业主共有的道路或者其他场地停放汽车的，应当按照规定施划停车位。
条件义务
-/
def check_f884e4c798b8_41 : Clause := .duty "占用业主共有的道路或者其他场地停放汽车的" "" "按照规定施划停车位"
theorem rule_f884e4c798b8_41 (f : Key → Fact) :
    evaluate check_f884e4c798b8_41 f = .opposed ↔ Opposed check_f884e4c798b8_41 f :=
  opposed_iff _ _
example : probes check_f884e4c798b8_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a1f1bed4cb9
原文节选
第十条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_fd6373e643ed_10 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_fd6373e643ed_10 (f : Key → Fact) :
    evaluate check_fd6373e643ed_10 f = .opposed ↔ Opposed check_fd6373e643ed_10 f :=
  opposed_iff _ _
example : probes check_fd6373e643ed_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六安市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d7363a10250
原文节选
第七条（节选）　在电梯内安装电子广告、智能控制系统、电动自行车智能阻止系统等设施的，不得影响电梯使用安全。
条件禁止
-/
def check_20a50979c7ae_7 : Clause := .ban "在电梯内安装电子广告、智能控制系统、电动自行车智能阻止系统等设施的" "" "影响电梯使用安全"
theorem rule_20a50979c7ae_7 (f : Key → Fact) :
    evaluate check_20a50979c7ae_7 f = .opposed ↔ Opposed check_20a50979c7ae_7 f :=
  opposed_iff _ _
example : probes check_20a50979c7ae_7 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第十一条（节选）　调解不成的，人民法院应当及时审理并作出裁判。
条件义务
-/
def check_9f4c4a6d8c16_11 : Clause := .duty "调解不成的" "人民法院" "及时审理并作出裁判"
theorem rule_9f4c4a6d8c16_11 (f : Key → Fact) :
    evaluate check_9f4c4a6d8c16_11 f = .opposed ↔ Opposed check_9f4c4a6d8c16_11 f :=
  opposed_iff _ _
example : probes check_9f4c4a6d8c16_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十四条（节选）　编制国土空间规划和相关专项规划涉及革命遗址遗迹的，应当征求同级文化和旅游、退役军人事务、党史研究部门的意见。
条件义务
-/
def check_11cf1ac2f1c6_14 : Clause := .duty "编制国土空间规划和相关专项规划涉及革命遗址遗迹的" "" "征求同级文化和旅游、退役军人事务、党史研究部门的意见"
theorem rule_11cf1ac2f1c6_14 (f : Key → Fact) :
    evaluate check_11cf1ac2f1c6_14 f = .opposed ↔ Opposed check_11cf1ac2f1c6_14 f :=
  opposed_iff _ _
example : probes check_11cf1ac2f1c6_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十二条（节选）　国有的革命遗址遗迹存在坍塌、损毁、灭失等重大风险的，市、县（区）人民政府应当及时组织开展抢救性保护和修复。
条件义务
-/
def check_11cf1ac2f1c6_22 : Clause := .duty "国有的革命遗址遗迹存在坍塌、损毁、灭失等重大风险的" "市、县（区）人民政府" "及时组织开展抢救性保护和修复"
theorem rule_11cf1ac2f1c6_22 (f : Key → Fact) :
    evaluate check_11cf1ac2f1c6_22 f = .opposed ↔ Opposed check_11cf1ac2f1c6_22 f :=
  opposed_iff _ _
example : probes check_11cf1ac2f1c6_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第二十五条（节选）　制作电影、电视、公益广告等需要使用革命遗址遗迹的，应当征得革命遗址遗迹保护责任人的同意。
条件义务
-/
def check_11cf1ac2f1c6_25 : Clause := .duty "制作电影、电视、公益广告等需要使用革命遗址遗迹的" "" "征得革命遗址遗迹保护责任人的同意"
theorem rule_11cf1ac2f1c6_25 (f : Key → Fact) :
    evaluate check_11cf1ac2f1c6_25 f = .opposed ↔ Opposed check_11cf1ac2f1c6_25 f :=
  opposed_iff _ _
example : probes check_11cf1ac2f1c6_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
