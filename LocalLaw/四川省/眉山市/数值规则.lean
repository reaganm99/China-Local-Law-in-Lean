import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文
第三十七条　违反本条例规定，在三苏遗址遗迹保护范围内，有下列行为之一的，按照下列规定予以处罚：
（一）违反第二十一条第一项的，造成损害尚不严重的，由三苏遗址遗迹保护管理机构要求其恢复原状、赔偿损失，由公安机关给予警告，或者处二百元以下罚款。
（二）违反第二十一条第二项、第三项的，由文物行政主管部门责令限期改正；拒不改正的，可以处二百元以下罚款。
（三）违反第二十一条第四项的，由文物行政主管部门责令改正或者清除；拒不改正或者清除的，依法代为清除，其费用由违法行为人承担；情节严重或者造成严重后果的，并处个人五十元以上二百元以下的罚款，单位五百元以上二千元以下的罚款。
罚款区间 · 「五十元以上二百元以下的罚款」
-/
def fine_2c90e5ba6a291d8f016d0445ae7054f5 := inBand 5000 20000
theorem rule_2c90e5ba6a291d8f016d0445ae7054f5 (fen : Nat) :
    fine_2c90e5ba6a291d8f016d0445ae7054f5 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5ba6a291d8f016d0445ae7054f5 4999, fine_2c90e5ba6a291d8f016d0445ae7054f5 5000, fine_2c90e5ba6a291d8f016d0445ae7054f5 20000, fine_2c90e5ba6a291d8f016d0445ae7054f5 20001) =
    (false, true, true, false) := by decide

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文
第六十七条　违反本条例第三十一条第三项规定，个人随意丢弃泡沫塑料餐饮具、塑料袋等个人产生的生活垃圾的，由市、区县人民政府环境卫生主管部门责令改正，处一百元以上二百元以下罚款。
罚款区间 · 「一百元以上二百元以下罚款」
-/
def fine_ff8081819ff54ab801a047879abc789a := inBand 10000 20000
theorem rule_ff8081819ff54ab801a047879abc789a (fen : Nat) :
    fine_ff8081819ff54ab801a047879abc789a fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000 :=
  offset_iff 10000 20000 fen (by decide)
example : (fine_ff8081819ff54ab801a047879abc789a 9999, fine_ff8081819ff54ab801a047879abc789a 10000, fine_ff8081819ff54ab801a047879abc789a 20000, fine_ff8081819ff54ab801a047879abc789a 20001) =
    (false, true, true, false) := by decide

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文
第五十五条　市人民政府的规章应当在公布后的三十日内报省人民代表大会常务委员会、省人民政府和市人民代表大会常务委员会备案。
期限余量 · 「三十日内」
-/
def left_4028abcc6127779301612820a6be624c := remaining .day 30
theorem rule_4028abcc6127779301612820a6be624c (used : Nat) :
    (∃ r : Int, left_4028abcc6127779301612820a6be624c .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_4028abcc6127779301612820a6be624c .day 29, left_4028abcc6127779301612820a6be624c .day 30, left_4028abcc6127779301612820a6be624c .day 31, left_4028abcc6127779301612820a6be624c .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文
第三十五条　修建性详细规划、建设项目规划设计方案审批前，市、县人民政府城乡规划主管部门应当在政府门户网站和建设项目现场醒目位置公示规划设计总平面图，公示时间不得少于七日。城乡规划主管部门应当听取意见，并在公示期满后七日内向提出意见的单位或者个人反馈处理情况。
期限余量 · 「七日内」
-/
def left_4028abcc612777930161281fd70c6158 := remaining .day 7
theorem rule_4028abcc612777930161281fd70c6158 (used : Nat) :
    (∃ r : Int, left_4028abcc612777930161281fd70c6158 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 7 :=
  remaining_iff .day 7 used
example : (left_4028abcc612777930161281fd70c6158 .day 6, left_4028abcc612777930161281fd70c6158 .day 7, left_4028abcc612777930161281fd70c6158 .day 8, left_4028abcc612777930161281fd70c6158 .workday 7) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文
第四十二条　违反本条例第三十二条第四款规定，垃圾收集转运站、污水处理厂、垃圾焚烧厂、垃圾填埋场站等场所的管理运营单位未采取有效措施防止恶臭气体排放的，由生态环境主管部门责令改正，处二万元以上十万元以下的罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下的罚款」
-/
def fine_ff8081819ff541ea01a04787aa5506e1 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a04787aa5506e1 (fen : Nat) :
    fine_ff8081819ff541ea01a04787aa5506e1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a04787aa5506e1 1999999, fine_ff8081819ff541ea01a04787aa5506e1 2000000, fine_ff8081819ff541ea01a04787aa5506e1 10000000, fine_ff8081819ff541ea01a04787aa5506e1 10000001) =
    (false, true, true, false) := by decide

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文
第六十一条　违反本条例第十四条第八项规定的，由市容环境卫生行政主管部门责令改正；拒不改正的，可以对宣传内容发布者处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_2c90e5ba65c68cf70167ee6caec44a98 := inBand 5000 20000
theorem rule_2c90e5ba65c68cf70167ee6caec44a98 (fen : Nat) :
    fine_2c90e5ba65c68cf70167ee6caec44a98 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_2c90e5ba65c68cf70167ee6caec44a98 4999, fine_2c90e5ba65c68cf70167ee6caec44a98 5000, fine_2c90e5ba65c68cf70167ee6caec44a98 20000, fine_2c90e5ba65c68cf70167ee6caec44a98 20001) =
    (false, true, true, false) := by decide

/- 《眉山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dabcf51a05ea
原文
第二十九条　违反本条例第十二条第五项规定焚烧冥币、纸钱、纸扎物等祭祀用品的，由市容环境卫生行政主管部门责令改正；情节严重或者造成严重后果的处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80808176d83e4a0176dabcf51a05ea := inBand 5000 20000
theorem rule_ff80808176d83e4a0176dabcf51a05ea (fen : Nat) :
    fine_ff80808176d83e4a0176dabcf51a05ea fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80808176d83e4a0176dabcf51a05ea 4999, fine_ff80808176d83e4a0176dabcf51a05ea 5000, fine_ff80808176d83e4a0176dabcf51a05ea 20000, fine_ff80808176d83e4a0176dabcf51a05ea 20001) =
    (false, true, true, false) := by decide

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文
第二十六条　业主委员会会议应当有过半数委员出席，业主委员会委员不得委托他人出席会议。业主委员会会议作出的决定必须经全体委员半数以上同意，决定文书应当加盖业主委员会印章。候补委员可以列席会议、发表意见，但不具有表决权。
业主委员会在职权范围内依法作出的决定，对全体业主具有法律约束力。业主委员会应当自决定作出之日起三日内在物业服务区域内显著位置公告，公告时间不少于七日。
期限余量 · 「自决定作出之日起三日内」
-/
def left_ff8081819014efb401904355877a3096 := remaining .day 3
theorem rule_ff8081819014efb401904355877a3096 (used : Nat) :
    (∃ r : Int, left_ff8081819014efb401904355877a3096 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 3 :=
  remaining_iff .day 3 used
example : (left_ff8081819014efb401904355877a3096 .day 2, left_ff8081819014efb401904355877a3096 .day 3, left_ff8081819014efb401904355877a3096 .day 4, left_ff8081819014efb401904355877a3096 .workday 3) =
    (some 1, some 0, some (-1), none) := by decide

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文
第四十九条　违反第二十一条第一款第三项规定，与保护水源无关的船舶停靠或者装卸的，由市、区县人民政府交通运输主管部门责令驶离，可处五万元以上二十万元以下罚款。
罚款区间 · 「五万元以上二十万元以下罚款」
-/
def fine_ff8081819ff54ab801a047876ad67897 := inBand 5000000 20000000
theorem rule_ff8081819ff54ab801a047876ad67897 (fen : Nat) :
    fine_ff8081819ff54ab801a047876ad67897 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000 :=
  offset_iff 5000000 20000000 fen (by decide)
example : (fine_ff8081819ff54ab801a047876ad67897 4999999, fine_ff8081819ff54ab801a047876ad67897 5000000, fine_ff8081819ff54ab801a047876ad67897 20000000, fine_ff8081819ff54ab801a047876ad67897 20000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
