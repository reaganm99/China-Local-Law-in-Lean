import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
原文
第四十条　违反本条例第二十六条规定，由公安机关处以警告；警告后不改正的，处以二百元以上五百元以下的罚款。
罚款区间 · 「二百元以上五百元以下的罚款」
-/
def fine_ff8081819ff54a6401a0807f20c372e5 := inBand 20000 50000
theorem rule_ff8081819ff54a6401a0807f20c372e5 (fen : Nat) :
    fine_ff8081819ff54a6401a0807f20c372e5 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (fine_ff8081819ff54a6401a0807f20c372e5 19999, fine_ff8081819ff54a6401a0807f20c372e5 20000, fine_ff8081819ff54a6401a0807f20c372e5 50000, fine_ff8081819ff54a6401a0807f20c372e5 50001) =
    (false, true, true, false) := by decide

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文
第三十九条　违反本条例第三十一条规定，建设单位在建设项目施工现场和房屋销售现场，未公示配建中小学校、幼儿园的办学性质、规模和标准、计划开工和计划竣工日期等信息的，由住房城乡建设部门责令限期改正；逾期不改正的，处五千元以上二万元以下罚款。
罚款区间 · 「五千元以上二万元以下罚款」
-/
def fine_ff8081818d0c9751018d1697e0d22706 := inBand 500000 2000000
theorem rule_ff8081818d0c9751018d1697e0d22706 (fen : Nat) :
    fine_ff8081818d0c9751018d1697e0d22706 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000 :=
  offset_iff 500000 2000000 fen (by decide)
example : (fine_ff8081818d0c9751018d1697e0d22706 499999, fine_ff8081818d0c9751018d1697e0d22706 500000, fine_ff8081818d0c9751018d1697e0d22706 2000000, fine_ff8081818d0c9751018d1697e0d22706 2000001) =
    (false, true, true, false) := by decide

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
原文
第十八条　违反本条例第十六条第一款规定，在城区河道禁止水域和时段内游泳、垂钓的，由水行政主管部门责令停止违法行为，拒不停止违法行为的，处五十元以上二百元以下罚款。
罚款区间 · 「五十元以上二百元以下罚款」
-/
def fine_ff80818189611b81018991bbaac43df3 := inBand 5000 20000
theorem rule_ff80818189611b81018991bbaac43df3 (fen : Nat) :
    fine_ff80818189611b81018991bbaac43df3 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000 :=
  offset_iff 5000 20000 fen (by decide)
example : (fine_ff80818189611b81018991bbaac43df3 4999, fine_ff80818189611b81018991bbaac43df3 5000, fine_ff80818189611b81018991bbaac43df3 20000, fine_ff80818189611b81018991bbaac43df3 20001) =
    (false, true, true, false) := by decide

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文
第四十四条　违反本条例第十九条规定，由城市供水行政主管部门责令停止违法行为，可以按照下列规定予以处罚：
（一）违反第一项、第二项规定的，处以一千元以上五千元以下罚款；
（二）违反第三项至五项规定的，处以五百元以上二千元以下罚款；
（三）违反第六项规定的，处以三千元以上二万元以下罚款；
（四）违反第七项至九项规定的，处以一万元以上三万元以下罚款；
（五）违反第十项规定的，处以三万元以上五万元以下罚款。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff8081819ff54a6401a0807ea65172db := inBand 1000000 3000000
theorem rule_ff8081819ff54a6401a0807ea65172db (fen : Nat) :
    fine_ff8081819ff54a6401a0807ea65172db fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff8081819ff54a6401a0807ea65172db 999999, fine_ff8081819ff54a6401a0807ea65172db 1000000, fine_ff8081819ff54a6401a0807ea65172db 3000000, fine_ff8081819ff54a6401a0807ea65172db 3000001) =
    (false, true, true, false) := by decide

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
原文
第四十八条　违反第三十九条规定的，责令改正，拒不改正的，处以五十元以上一百元以下罚款。
罚款区间 · 「五十元以上一百元以下罚款」
-/
def fine_ff8081819ff54ab801a0807e3a611090 := inBand 5000 10000
theorem rule_ff8081819ff54ab801a0807e3a611090 (fen : Nat) :
    fine_ff8081819ff54ab801a0807e3a611090 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000 :=
  offset_iff 5000 10000 fen (by decide)
example : (fine_ff8081819ff54ab801a0807e3a611090 4999, fine_ff8081819ff54ab801a0807e3a611090 5000, fine_ff8081819ff54ab801a0807e3a611090 10000, fine_ff8081819ff54ab801a0807e3a611090 10001) =
    (false, true, true, false) := by decide

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
原文
第二十二条　违反本条例第十四条规定的，由生态环境主管部门或者其他负有扬尘污染防治监督管理职责的部门责令改正，处二万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。
罚款区间 · 「二万元以上十万元以下罚款」
-/
def fine_ff8081819ff541ea01a0807c52af1d28 := inBand 2000000 10000000
theorem rule_ff8081819ff541ea01a0807c52af1d28 (fen : Nat) :
    fine_ff8081819ff541ea01a0807c52af1d28 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000 :=
  offset_iff 2000000 10000000 fen (by decide)
example : (fine_ff8081819ff541ea01a0807c52af1d28 1999999, fine_ff8081819ff541ea01a0807c52af1d28 2000000, fine_ff8081819ff541ea01a0807c52af1d28 10000000, fine_ff8081819ff541ea01a0807c52af1d28 10000001) =
    (false, true, true, false) := by decide

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
原文
第二十八条　违反本条例第二十六条第一项、第二项规定的，由消防救援机构责令改正，对单位处五千元以上五万元以下罚款，对个人处警告或者五百元以下罚款；
违反本条例第二十六条第三项至第六项规定的，由消防救援机构责令改正；拒不改正的，处二百元以上一千元以下罚款；
违反本条例第二十六条第七项规定的，由消防救援机构责令改正，对经营性单位和个人处二千元以上一万元以下罚款，对非经营性单位和个人处五百元以上一千元以下罚款；
违反本条例第二十六条第八项、第九项规定的，由消防救援机构责令立即清除、消除危险、停产停业，并处五千元以上五万元以下罚款；
违反本条例第二十六条第十项规定的，由消防救援机构责令限期改正；逾期不改正的，责令停止使用，可以并处一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081818364d9030183833e0faa5943 := inBand 100000 500000
theorem rule_ff8081818364d9030183833e0faa5943 (fen : Nat) :
    fine_ff8081818364d9030183833e0faa5943 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081818364d9030183833e0faa5943 99999, fine_ff8081818364d9030183833e0faa5943 100000, fine_ff8081818364d9030183833e0faa5943 500000, fine_ff8081818364d9030183833e0faa5943 500001) =
    (false, true, true, false) := by decide

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
原文
第二十三条　违反本条例第十条第二款规定的，由市区饮用水水源所在地县（区）公安机关责令改正，处五万元以上十万元以下的罚款。
罚款区间 · 「五万元以上十万元以下的罚款」
-/
def fine_ff8081819ff54ab801a0807d179f1087 := inBand 5000000 10000000
theorem rule_ff8081819ff54ab801a0807d179f1087 (fen : Nat) :
    fine_ff8081819ff54ab801a0807d179f1087 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000 :=
  offset_iff 5000000 10000000 fen (by decide)
example : (fine_ff8081819ff54ab801a0807d179f1087 4999999, fine_ff8081819ff54ab801a0807d179f1087 5000000, fine_ff8081819ff54ab801a0807d179f1087 10000000, fine_ff8081819ff54ab801a0807d179f1087 10000001) =
    (false, true, true, false) := by decide

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
原文
第三十四条　有下列行为之一的，按照下列规定予以处罚：
（一）高空抛物的，由公安机关给予警告或者处一千元以上三千元以下罚款，造成他人损害的，依法承担法律责任；
（二）在禁止吸烟的场所和区域吸烟的，由卫生健康部门处五十元以上二百元以下罚款；
（三）随地吐痰、便溺的，由城市管理行政执法部门处五十元以上二百元以下罚款。
罚款区间 · 「一千元以上三千元以下罚款」
-/
def fine_ff808181857bca5e018581779c6b0d15 := inBand 100000 300000
theorem rule_ff808181857bca5e018581779c6b0d15 (fen : Nat) :
    fine_ff808181857bca5e018581779c6b0d15 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000 :=
  offset_iff 100000 300000 fen (by decide)
example : (fine_ff808181857bca5e018581779c6b0d15 99999, fine_ff808181857bca5e018581779c6b0d15 100000, fine_ff808181857bca5e018581779c6b0d15 300000, fine_ff808181857bca5e018581779c6b0d15 300001) =
    (false, true, true, false) := by decide

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文
第二十五条　违反本条例第十二条规定，有下列行为之一的，由气象主管机构或者其他有关部门按照权限责令改正，给予警告；拒不改正的，处一万元以上三万元以下罚款；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：
（一）应当安装雷电防护装置而拒不安装的；
（二）使用不符合使用要求的雷电防护装置或者产品的；
（三）已有雷电防护装置，拒绝进行检测或者经检测不合格又拒不整改的。
罚款区间 · 「一万元以上三万元以下罚款」
-/
def fine_ff80818190734f1d0190a0acc8926102 := inBand 1000000 3000000
theorem rule_ff80818190734f1d0190a0acc8926102 (fen : Nat) :
    fine_ff80818190734f1d0190a0acc8926102 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000 :=
  offset_iff 1000000 3000000 fen (by decide)
example : (fine_ff80818190734f1d0190a0acc8926102 999999, fine_ff80818190734f1d0190a0acc8926102 1000000, fine_ff80818190734f1d0190a0acc8926102 3000000, fine_ff80818190734f1d0190a0acc8926102 3000001) =
    (false, true, true, false) := by decide

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
原文
第二十九条　违反本条例第十六条第二款规定，在黄河故道湿地保护范围内实施追逐、惊扰、引诱拍摄、制造高分贝噪声、闪烁射灯等干扰野生动物生息繁衍的，由县（区）人民政府自然资源主管部门，责令停止违法行为，情节严重的，处以一千元以上五千元以下罚款。
罚款区间 · 「一千元以上五千元以下罚款」
-/
def fine_ff8081819ff541ea01a0807d96381d52 := inBand 100000 500000
theorem rule_ff8081819ff541ea01a0807d96381d52 (fen : Nat) :
    fine_ff8081819ff541ea01a0807d96381d52 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000 :=
  offset_iff 100000 500000 fen (by decide)
example : (fine_ff8081819ff541ea01a0807d96381d52 99999, fine_ff8081819ff541ea01a0807d96381d52 100000, fine_ff8081819ff541ea01a0807d96381d52 500000, fine_ff8081819ff541ea01a0807d96381d52 500001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
