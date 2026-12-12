import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

/- 《自贡历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b9f3fec6bc6
原文节选
第四十九条（节选）　违反本条例第二十八条第一款、第二十九条规定，在核心保护范围内进行新建、扩建活动，或者在建设控制地带内从事违反建（构）筑物高度、建筑体量、色彩等控制要求的建设活动的，由自然资源行政主管部门责令停止建设；
责令事项核对
-/
def check_336cf44b95eb_49 : Rule := ⟨"违反本条例第二十八条第一款、第二十九条规定，在核心保护范围内进行新建、扩建活动，或者在建设控制地带内从事违反建（构）筑物高度、建筑体量、色彩等控制要求的建设活动的", "自然资源行政主管部门", "", .unmarked, "停止建设"⟩
theorem rule_336cf44b95eb_49 (e : Evidence) :
    review check_336cf44b95eb_49 e = .matched ↔ matched check_336cf44b95eb_49 e :=
  matched_iff check_336cf44b95eb_49 e
example : tests check_336cf44b95eb_49 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .matched, .matched, .matched] := by rfl

/- 《自贡市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538d82db34c8
原文节选
第三十条（节选）　违反本条例第十六条第一款规定未在指定区域设置小型户外广告的，由城市管理和综合执法主管部门责令限期改正；
限期指令核对
-/
def check_fc82d0858a7d_30 : Rule := ⟨"违反本条例第十六条第一款规定未在指定区域设置小型户外广告的", "城市管理和综合执法主管部门", "", .deadline, "改正"⟩
theorem rule_fc82d0858a7d_30 (e : Evidence) :
    review check_fc82d0858a7d_30 e = .matched ↔ matched check_fc82d0858a7d_30 e :=
  matched_iff check_fc82d0858a7d_30 e
example : tests check_fc82d0858a7d_30 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

/- 《自贡市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1538c30b634b9
原文节选
第三十一条（节选）　违反本条例第十六条规定，管理单位未保障所管理的工程设施完好的，由市、区县人民政府有关部门责令限期改正。
限期指令核对
-/
def check_82603b88909e_31 : Rule := ⟨"违反本条例第十六条规定，管理单位未保障所管理的工程设施完好的", "市、区县人民政府有关部门", "", .deadline, "改正"⟩
theorem rule_82603b88909e_31 (e : Evidence) :
    review check_82603b88909e_31 e = .matched ↔ matched check_82603b88909e_31 e :=
  matched_iff check_82603b88909e_31 e
example : tests check_82603b88909e_31 =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     .matched, .timingGap, .timingGap, .pending] := by rfl

end LocalLaw.Supplement
