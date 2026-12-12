import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文
第七条　下列规范性文件，应当自发布之日起三十日内由制定机关报送市人大常委会备案：
（一）市人民政府制定的政府规章；
（二）市人民政府及其办公室制定的规范性文件；
（三）市监察委员会制定的规范性文件；
（四）市中级人民法院、市人民检察院制定的规范性文件；
（五）本市地方性法规授权市人民政府及其部门制定的规范性文件；
（六）县（市、区）人大及其常委会作出的决议、决定等规范性文件；
（七）依法应当向市人大常委会报送备案的其他规范性文件。
期限余量 · 「自发布之日起三十日内」
-/
def left_ff80818198a7ecd4019913b42dc003a8 := remaining .day 30
theorem rule_ff80818198a7ecd4019913b42dc003a8 (used : Nat) :
    (∃ r : Int, left_ff80818198a7ecd4019913b42dc003a8 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (left_ff80818198a7ecd4019913b42dc003a8 .day 29, left_ff80818198a7ecd4019913b42dc003a8 .day 30, left_ff80818198a7ecd4019913b42dc003a8 .day 31, left_ff80818198a7ecd4019913b42dc003a8 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文
第五十四条　市人民政府应当自本条例施行之日起六十个工作日内，作出配套的实施细则的规定。
期限余量 · 「自本条例施行之日起六十个工作日内」
-/
def left_ff8081817fa7f2c0017fa9e765120361 := remaining .workday 60
theorem rule_ff8081817fa7f2c0017fa9e765120361 (used : Nat) :
    (∃ r : Int, left_ff8081817fa7f2c0017fa9e765120361 .workday used = some r ∧ 0 ≤ r) ↔ used ≤ 60 :=
  remaining_iff .workday 60 used
example : (left_ff8081817fa7f2c0017fa9e765120361 .workday 59, left_ff8081817fa7f2c0017fa9e765120361 .workday 60, left_ff8081817fa7f2c0017fa9e765120361 .workday 61, left_ff8081817fa7f2c0017fa9e765120361 .day 60) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文
第三十三条　机动车定期检验、抽测或者路检结果不符合排放标准的，机动车所有人或者使用人应当在规定的检验期限内进行维修治理，并按照要求进行复检。对复检结果有异议的，机动车所有人或者使用人可以在收到复检结果之日起十日内，向检验机构申请复核；检验机构应当自收到申请之日起五日内做出复核决定。
期限余量 · 「自收到申请之日起五日内」
-/
def left_ff8081817f3b2e8d017f55477f2848da := remaining .day 5
theorem rule_ff8081817f3b2e8d017f55477f2848da (used : Nat) :
    (∃ r : Int, left_ff8081817f3b2e8d017f55477f2848da .day used = some r ∧ 0 ≤ r) ↔ used ≤ 5 :=
  remaining_iff .day 5 used
example : (left_ff8081817f3b2e8d017f55477f2848da .day 4, left_ff8081817f3b2e8d017f55477f2848da .day 5, left_ff8081817f3b2e8d017f55477f2848da .day 6, left_ff8081817f3b2e8d017f55477f2848da .workday 5) =
    (some 1, some 0, some (-1), none) := by decide

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文
第六十三条　违反本条例第四十一条规定，从事生活垃圾收集、运输单位将已分类投放的生活垃圾混合收集、运输的，由环境卫生主管部门责令改正，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def fine_ff8081818a22132f018a2bb9b16c344b := inBand 500000 5000000
theorem rule_ff8081818a22132f018a2bb9b16c344b (fen : Nat) :
    fine_ff8081818a22132f018a2bb9b16c344b fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (fine_ff8081818a22132f018a2bb9b16c344b 499999, fine_ff8081818a22132f018a2bb9b16c344b 500000, fine_ff8081818a22132f018a2bb9b16c344b 5000000, fine_ff8081818a22132f018a2bb9b16c344b 5000001) =
    (false, true, true, false) := by decide

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文
第十八条　违反本条例规定，在禁止焚烧的区域和时段露天焚烧秸秆的，由县级以上人民政府确定的监督管理部门责令改正，可以处五百元以上二千元以下罚款。
罚款区间 · 「五百元以上二千元以下罚款」
-/
def fine_ff8081819fad3f6e019fd64b8bf4343c := inBand 50000 200000
theorem rule_ff8081819fad3f6e019fd64b8bf4343c (fen : Nat) :
    fine_ff8081819fad3f6e019fd64b8bf4343c fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081819fad3f6e019fd64b8bf4343c 49999, fine_ff8081819fad3f6e019fd64b8bf4343c 50000, fine_ff8081819fad3f6e019fd64b8bf4343c 200000, fine_ff8081819fad3f6e019fd64b8bf4343c 200001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
