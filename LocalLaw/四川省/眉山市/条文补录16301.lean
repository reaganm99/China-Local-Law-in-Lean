import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第九条（节选）　市、区县人民政府应当鼓励、引导公众有序参与市容和环境卫生管理，对在市容和环境卫生管理事业中做出下列贡献之一的单位和个人依法予以表扬、奖励：（一）投资、捐赠或者义务从事市容和环境卫生管理事业，贡献突出的；（二）劝阻、制止、举报市容和环境卫生领域的违法行为，贡献突出的；
按引导语核对前两项的归属
-/
def check_97d3876da6a5_9 : Rule :=
  ⟨"市、区县人民政府应当鼓励、引导公众有序参与市容和环境卫生管理，对在市容和环境卫生管理事业中做出下列贡献之一的单位和个人依法予以表扬、奖励", .member, "投资、捐赠或者义务从事市容和环境卫生管理事业，贡献突出的", "劝阻、制止、举报市容和环境卫生领域的违法行为，贡献突出的"⟩
theorem rule_97d3876da6a5_9 (e : Evidence) (i : Position) :
    review check_97d3876da6a5_9 e i = .listed ↔
    e.applies check_97d3876da6a5_9 i (words check_97d3876da6a5_9 i) = .yes ∧
    e.fact check_97d3876da6a5_9 i (words check_97d3876da6a5_9 i) = .yes :=
  positive_iff check_97d3876da6a5_9 e i
example : tests check_97d3876da6a5_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文节选
第十二条（节选）　禁止下列行为：（一）随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮及食品包装等废弃物，随地便溺。（二）在非指定地点倾倒垃圾、污水、粪便等废弃物或者将废弃物扫入、排入城市排水沟、地下管道。
按引导语核对前两项禁止事项
-/
def check_35ace803d647_12 : Rule :=
  ⟨"禁止下列行为", .ban, "随地吐痰、吐口香糖，乱扔烟蒂、纸屑、果皮及食品包装等废弃物，随地便溺", "在非指定地点倾倒垃圾、污水、粪便等废弃物或者将废弃物扫入、排入城市排水沟、地下管道"⟩
theorem rule_35ace803d647_12 (e : Evidence) (i : Position) :
    review check_35ace803d647_12 e i = .prohibited ↔
    e.applies check_35ace803d647_12 i (words check_35ace803d647_12 i) = .yes ∧
    e.fact check_35ace803d647_12 i (words check_35ace803d647_12 i) = .yes :=
  positive_iff check_35ace803d647_12 e i
example : tests check_35ace803d647_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第三十九条（节选）　集中式饮用水水源保护区内的乡（镇）人民政府履行下列职责：（一）制定乡（镇）集中式饮用水水源地保护管理办法和应急预案；（二）在集中式饮用水水源准保护区内规范化建设公共厕所，配套生活垃圾收集转运设备，并完成清洁化改造；
按引导语核对前两项义务
-/
def check_004236776583_39 : Rule :=
  ⟨"集中式饮用水水源保护区内的乡（镇）人民政府履行下列职责", .must, "制定乡（镇）集中式饮用水水源地保护管理办法和应急预案", "在集中式饮用水水源准保护区内规范化建设公共厕所，配套生活垃圾收集转运设备，并完成清洁化改造"⟩
theorem rule_004236776583_39 (e : Evidence) (i : Position) :
    review check_004236776583_39 e i = .fulfilled ↔
    e.applies check_004236776583_39 i (words check_004236776583_39 i) = .yes ∧
    e.fact check_004236776583_39 i (words check_004236776583_39 i) = .yes :=
  positive_iff check_004236776583_39 e i
example : tests check_004236776583_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
