import Std

/- 《重庆市宪法宣誓实施办法》
重庆市人民代表大会常务委员会 · 索引公布日 2018-09-29，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
-/

namespace LocalLaw.«重庆市».«本级».«重庆市宪法宣誓实施办法»

/- 原文
第三条　宣誓誓词如下：
我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！
-/

/- 宣誓誓词。宣誓按第三条所列全文作出。 -/
def statutoryOath : String :=
  "我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！"

def oathTextMatches (text : String) : Bool := text == statutoryOath

theorem oathTextMatchesIff (text : String) :
    oathTextMatches text = true ↔ text = statutoryOath := by
  simp [oathTextMatches]

example : oathTextMatches "我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！" = true := by decide
example : oathTextMatches "我宣誓：忠于中华人民共和国宪法。" = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市宪法宣誓实施办法»
