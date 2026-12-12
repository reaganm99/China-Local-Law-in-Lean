import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第十六条（节选）　城市建筑物临街面不得设置油烟排放管道；
直接禁止行为
-/
def check_c5a06f06bd49_16 : Rule := ⟨.direct, "城市建筑物临街面", "", "设置油烟排放管道"⟩
theorem rule_c5a06f06bd49_16 (e : Evidence) :
    review check_c5a06f06bd49_16 e = .conflict ↔ conflictFacts check_c5a06f06bd49_16 e :=
  conflict_iff check_c5a06f06bd49_16 e
example : tests check_c5a06f06bd49_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第二十五条（节选）　国家机关、主要道路、车站、医院、学校和幼儿园周边不得设置临时经营场所。
直接禁止行为
-/
def check_c5a06f06bd49_25 : Rule := ⟨.direct, "国家机关、主要道路、车站、医院、学校和幼儿园周边", "", "设置临时经营场所"⟩
theorem rule_c5a06f06bd49_25 (e : Evidence) :
    review check_c5a06f06bd49_25 e = .conflict ↔ conflictFacts check_c5a06f06bd49_25 e :=
  conflict_iff check_c5a06f06bd49_25 e
example : tests check_c5a06f06bd49_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第十八条（节选）　国家机关、事业单位不得违反合同约定拖欠或者变相拖欠市场主体的货物、工程、服务等账款。
直接禁止行为
-/
def check_e2b28ad575cd_18 : Rule := ⟨.direct, "国家机关、事业单位", "", "违反合同约定拖欠或者变相拖欠市场主体的货物、工程、服务等账款"⟩
theorem rule_e2b28ad575cd_18 (e : Evidence) :
    review check_e2b28ad575cd_18 e = .conflict ↔ conflictFacts check_e2b28ad575cd_18 e :=
  conflict_iff check_e2b28ad575cd_18 e
example : tests check_e2b28ad575cd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市城区建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d269c7958
原文节选
第二十六条（节选）　禁止涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准证书。
直接禁止行为
-/
def check_5652cb56fbaf_26 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者以其他形式非法转让建筑垃圾处置核准证书"⟩
theorem rule_5652cb56fbaf_26 (e : Evidence) :
    review check_5652cb56fbaf_26 e = .conflict ↔ conflictFacts check_5652cb56fbaf_26 e :=
  conflict_iff check_5652cb56fbaf_26 e
example : tests check_5652cb56fbaf_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十三条（节选）　其他单位和个人都不得在城市道路设置临时停车泊位。
直接禁止行为
-/
def check_be2d2b58c510_13 : Rule := ⟨.direct, "其他单位和个人都", "", "在城市道路设置临时停车泊位"⟩
theorem rule_be2d2b58c510_13 (e : Evidence) :
    review check_be2d2b58c510_13 e = .conflict ↔ conflictFacts check_be2d2b58c510_13 e :=
  conflict_iff check_be2d2b58c510_13 e
example : tests check_be2d2b58c510_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十一条（节选）　禁止在国土空间规划已经确定的通风廊道区域内新建、改建、扩建排放大气污染物的工业项目；
直接禁止行为
-/
def check_575e05332953_11 : Rule := ⟨.direct, "", "", "在国土空间规划已经确定的通风廊道区域内新建、改建、扩建排放大气污染物的工业项目"⟩
theorem rule_575e05332953_11 (e : Evidence) :
    review check_575e05332953_11 e = .conflict ↔ conflictFacts check_575e05332953_11 e :=
  conflict_iff check_575e05332953_11 e
example : tests check_575e05332953_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第三十七条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_575e05332953_37 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_575e05332953_37 (e : Evidence) :
    review check_575e05332953_37 e = .conflict ↔ conflictFacts check_575e05332953_37 e :=
  conflict_iff check_575e05332953_37 e
example : tests check_575e05332953_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四十三条（节选）　禁止在省级以上人民政府划定的区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_575e05332953_43 : Rule := ⟨.direct, "", "", "在省级以上人民政府划定的区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_575e05332953_43 (e : Evidence) :
    review check_575e05332953_43 e = .conflict ↔ conflictFacts check_575e05332953_43 e :=
  conflict_iff check_575e05332953_43 e
example : tests check_575e05332953_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
