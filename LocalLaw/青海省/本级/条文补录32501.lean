import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

/- 《青海省实行国家工作人员宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f3bfd587919
原文节选
第三条（节选）　我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！
地方宣誓条款的承诺次序
-/
def orderedPledge_5b031be392b9_3 : List String := ["我宣誓", "忠于中华人民共和国宪法", "维护宪法权威", "履行法定职责", "忠于祖国", "忠于人民", "恪尽职守", "廉洁奉公", "接受人民监督", "为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗"]
def pledge_5b031be392b9_3 (parts : List String) : Bool := decide (parts = orderedPledge_5b031be392b9_3)
theorem rule_5b031be392b9_3 (xs : List String) :
    pledge_5b031be392b9_3 xs = true ↔ xs = orderedPledge_5b031be392b9_3 := by simp [pledge_5b031be392b9_3]
example : pledge_5b031be392b9_3 ["我宣誓", "忠于中华人民共和国宪法", "维护宪法权威", "履行法定职责", "忠于祖国", "忠于人民", "恪尽职守", "廉洁奉公", "接受人民监督", "为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗"] = true := by decide
example : pledge_5b031be392b9_3 orderedPledge_5b031be392b9_3.reverse = false := by decide
example : pledge_5b031be392b9_3 orderedPledge_5b031be392b9_3.tail = false := by decide

end LocalLaw.Supplement
