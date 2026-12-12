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

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第三十三条（节选）　法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的，应当向主任会议报告。
条件义务
-/
def check_9585e9b28bbf_33 : Clause := .duty "法制委员会和有关委员会之间对地方性法规草案的重要问题意见不一致的" "" "向主任会议报告"
theorem rule_9585e9b28bbf_33 (f : Key → Fact) :
    evaluate check_9585e9b28bbf_33 f = .opposed ↔ Opposed check_9585e9b28bbf_33 f :=
  opposed_iff _ _
example : probes check_9585e9b28bbf_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第四十六条（节选）　地方性法规明确要求有关机关对专门事项作出配套具体规定的，有关机关应当自地方性法规施行之日起1年内作出规定。
条件义务
-/
def check_9585e9b28bbf_46 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套具体规定的" "有关机关" "自地方性法规施行之日起1年内作出规定"
theorem rule_9585e9b28bbf_46 (f : Key → Fact) :
    evaluate check_9585e9b28bbf_46 f = .opposed ↔ Opposed check_9585e9b28bbf_46 f :=
  opposed_iff _ _
example : probes check_9585e9b28bbf_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十条（节选）　因特殊情况确需调整的，应当按照原批准程序审批。
条件义务
-/
def check_841d63c6c2e1_10 : Clause := .duty "因特殊情况确需调整的" "" "按照原批准程序审批"
theorem rule_841d63c6c2e1_10 (f : Key → Fact) :
    evaluate check_841d63c6c2e1_10 f = .opposed ↔ Opposed check_841d63c6c2e1_10 f :=
  opposed_iff _ _
example : probes check_841d63c6c2e1_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十七条（节选）　设计方案确需改变的，不得降低绿化指标。
条件禁止
-/
def check_841d63c6c2e1_17 : Clause := .ban "设计方案确需改变的" "" "降低绿化指标"
theorem rule_841d63c6c2e1_17 (f : Key → Fact) :
    evaluate check_841d63c6c2e1_17 f = .opposed ↔ Opposed check_841d63c6c2e1_17 f :=
  opposed_iff _ _
example : probes check_841d63c6c2e1_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十三条（节选）　历史建筑有损毁危险的，保护责任人应当及时依法维护和修缮。
条件义务
-/
def check_6b0a80e7f27c_13 : Clause := .duty "历史建筑有损毁危险的" "保护责任人" "及时依法维护和修缮"
theorem rule_6b0a80e7f27c_13 (f : Key → Fact) :
    evaluate check_6b0a80e7f27c_13 f = .opposed ↔ Opposed check_6b0a80e7f27c_13 f :=
  opposed_iff _ _
example : probes check_6b0a80e7f27c_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十五条（节选）　确实无法避开的，市、县（市、区）人民政府及其有关部门应当按照相关规定采取相应的安全防护措施。
条件义务
-/
def check_db6e3f0fe175_25 : Clause := .duty "确实无法避开的" "市、县（市、区）人民政府及其有关部门" "按照相关规定采取相应的安全防护措施"
theorem rule_db6e3f0fe175_25 (f : Key → Fact) :
    evaluate check_db6e3f0fe175_25 f = .opposed ↔ Opposed check_db6e3f0fe175_25 f :=
  opposed_iff _ _
example : probes check_db6e3f0fe175_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况，并至少每季度向社会公开一次饮用水安全状况信息。
并列义务
-/
def check_db6e3f0fe175_28 : Clause := .both "市、县（市、区）人民政府" "组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况" "至少每季度向社会公开一次饮用水安全状况信息"
theorem rule_db6e3f0fe175_28 (f : Key → Fact) :
    evaluate check_db6e3f0fe175_28 f = .opposed ↔ Opposed check_db6e3f0fe175_28 f :=
  opposed_iff _ _
example : probes check_db6e3f0fe175_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第二十四条（节选）　革命遗址存在坍塌、损毁、灭失等重大安全隐患的，市、县（市、区）人民政府应当及时采取抢救性保护和修复措施予以保护。
条件义务
-/
def check_5db6512e4cd0_24 : Clause := .duty "革命遗址存在坍塌、损毁、灭失等重大安全隐患的" "市、县（市、区）人民政府" "及时采取抢救性保护和修复措施予以保护"
theorem rule_5db6512e4cd0_24 (f : Key → Fact) :
    evaluate check_5db6512e4cd0_24 f = .opposed ↔ Opposed check_5db6512e4cd0_24 f :=
  opposed_iff _ _
example : probes check_5db6512e4cd0_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
