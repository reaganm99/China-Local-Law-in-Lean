import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五条（节选）　本市地方性法规不得与宪法、法律、行政法规、本省的地方性法规相抵触。
直接禁止行为
-/
def check_0bcc604ae9f4_5 : Rule := ⟨.direct, "本市地方性法规", "", "与宪法、法律、行政法规、本省的地方性法规相抵触"⟩
theorem rule_0bcc604ae9f4_5 (e : Evidence) :
    review check_0bcc604ae9f4_5 e = .conflict ↔ conflictFacts check_0bcc604ae9f4_5 e :=
  conflict_iff check_0bcc604ae9f4_5 e
example : tests check_0bcc604ae9f4_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十五条（节选）　禁止无资质或者超越资质范围承接城市供水工程设计、施工、监理业务。
直接禁止行为
-/
def check_32a51c9df1f8_15 : Rule := ⟨.direct, "", "", "无资质或者超越资质范围承接城市供水工程设计、施工、监理业务"⟩
theorem rule_32a51c9df1f8_15 (e : Evidence) :
    review check_32a51c9df1f8_15 e = .conflict ↔ conflictFacts check_32a51c9df1f8_15 e :=
  conflict_iff check_32a51c9df1f8_15 e
example : tests check_32a51c9df1f8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十四条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_1c75d3640d9e_24 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_1c75d3640d9e_24 (e : Evidence) :
    review check_1c75d3640d9e_24 e = .conflict ↔ conflictFacts check_1c75d3640d9e_24 e :=
  conflict_iff check_1c75d3640d9e_24 e
example : tests check_1c75d3640d9e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第三十六条（节选）　供热单位不得擅自转让、移交和放弃供热设施管理责任。
擅自行为限制
-/
def check_1c75d3640d9e_36 : Rule := ⟨.unilateral, "供热单位", "擅自", "转让、移交和放弃供热设施管理责任"⟩
theorem rule_1c75d3640d9e_36 (e : Evidence) :
    review check_1c75d3640d9e_36 e = .conflict ↔ conflictFacts check_1c75d3640d9e_36 e :=
  conflict_iff check_1c75d3640d9e_36 e
example : tests check_1c75d3640d9e_36 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第三十五条（节选）　禁止生产、销售、进口、使用不符合国家标准的车（船）用和非道路移动机械燃料。
直接禁止行为
-/
def check_326ad5b7b7fa_35 : Rule := ⟨.direct, "", "", "生产、销售、进口、使用不符合国家标准的车（船）用和非道路移动机械燃料"⟩
theorem rule_326ad5b7b7fa_35 (e : Evidence) :
    review check_326ad5b7b7fa_35 e = .conflict ↔ conflictFacts check_326ad5b7b7fa_35 e :=
  conflict_iff check_326ad5b7b7fa_35 e
example : tests check_326ad5b7b7fa_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十三条（节选）　城市规划区内不得设置砂石料场；
直接禁止行为
-/
def check_326ad5b7b7fa_43 : Rule := ⟨.direct, "城市规划区内", "", "设置砂石料场"⟩
theorem rule_326ad5b7b7fa_43 (e : Evidence) :
    review check_326ad5b7b7fa_43 e = .conflict ↔ conflictFacts check_326ad5b7b7fa_43 e :=
  conflict_iff check_326ad5b7b7fa_43 e
example : tests check_326ad5b7b7fa_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十八条（节选）　在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，禁止新建、改建、扩建产生油烟、异味、废气的餐饮服务、服装干洗和机动车维修（喷漆）项目。
直接禁止行为
-/
def check_326ad5b7b7fa_48 : Rule := ⟨.direct, "在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内，", "", "新建、改建、扩建产生油烟、异味、废气的餐饮服务、服装干洗和机动车维修（喷漆）项目"⟩
theorem rule_326ad5b7b7fa_48 (e : Evidence) :
    review check_326ad5b7b7fa_48 e = .conflict ↔ conflictFacts check_326ad5b7b7fa_48 e :=
  conflict_iff check_326ad5b7b7fa_48 e
example : tests check_326ad5b7b7fa_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第五十条（节选）　禁止焚烧电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_326ad5b7b7fa_50 : Rule := ⟨.direct, "", "", "焚烧电子废弃物、沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_326ad5b7b7fa_50 (e : Evidence) :
    review check_326ad5b7b7fa_50 e = .conflict ↔ conflictFacts check_326ad5b7b7fa_50 e :=
  conflict_iff check_326ad5b7b7fa_50 e
example : tests check_326ad5b7b7fa_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963
原文节选
第十六条（节选）　其他组织和个人不得向社会发布气象预报、灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_ecbdbed0905e_16 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布气象预报、灾害性天气警报和气象灾害预警信号"⟩
theorem rule_ecbdbed0905e_16 (e : Evidence) :
    review check_ecbdbed0905e_16 e = .conflict ↔ conflictFacts check_ecbdbed0905e_16 e :=
  conflict_iff check_ecbdbed0905e_16 e
example : tests check_ecbdbed0905e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三十五条（节选）　在堤防和护堤地，禁止建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动。
直接禁止行为
-/
def check_9fe317f3f6e9_35 : Rule := ⟨.direct, "在堤防和护堤地，", "", "建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动"⟩
theorem rule_9fe317f3f6e9_35 (e : Evidence) :
    review check_9fe317f3f6e9_35 e = .conflict ↔ conflictFacts check_9fe317f3f6e9_35 e :=
  conflict_iff check_9fe317f3f6e9_35 e
example : tests check_9fe317f3f6e9_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第三十六条（节选）　严禁违法侵占、围垦河道。
直接禁止行为
-/
def check_9fe317f3f6e9_36 : Rule := ⟨.direct, "", "", "违法侵占、围垦河道"⟩
theorem rule_9fe317f3f6e9_36 (e : Evidence) :
    review check_9fe317f3f6e9_36 e = .conflict ↔ conflictFacts check_9fe317f3f6e9_36 e :=
  conflict_iff check_9fe317f3f6e9_36 e
example : tests check_9fe317f3f6e9_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市辽河老街历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
原文节选
第三十三条（节选）　辽河老街历史文化街区保护范围内禁止经营KTV、歌舞厅、游戏厅、网吧等不符合历史文化街区内涵的项目。
直接禁止行为
-/
def check_02d0249ae2b0_33 : Rule := ⟨.direct, "辽河老街历史文化街区保护范围内", "", "经营KTV、歌舞厅、游戏厅、网吧等不符合历史文化街区内涵的项目"⟩
theorem rule_02d0249ae2b0_33 (e : Evidence) :
    review check_02d0249ae2b0_33 e = .conflict ↔ conflictFacts check_02d0249ae2b0_33 e :=
  conflict_iff check_02d0249ae2b0_33 e
example : tests check_02d0249ae2b0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10
原文节选
第十三条（节选）　禁止以歪曲、贬损等方式对非物质文化遗产项目进行创作、改编、出版、表演、展示、产品开发等活动。
直接禁止行为
-/
def check_343f08b9059a_13 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式对非物质文化遗产项目进行创作、改编、出版、表演、展示、产品开发等活动"⟩
theorem rule_343f08b9059a_13 (e : Evidence) :
    review check_343f08b9059a_13 e = .conflict ↔ conflictFacts check_343f08b9059a_13 e :=
  conflict_iff check_343f08b9059a_13 e
example : tests check_343f08b9059a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第十三条（节选）　在饮用水水源一级保护区、二级保护区、准保护区内，禁止法律、法规规定的可能污染饮用水水体的活动。
直接禁止行为
-/
def check_eb769f1df913_13 : Rule := ⟨.direct, "在饮用水水源一级保护区、二级保护区、准保护区内，", "", "法律、法规规定的可能污染饮用水水体的活动"⟩
theorem rule_eb769f1df913_13 (e : Evidence) :
    review check_eb769f1df913_13 e = .conflict ↔ conflictFacts check_eb769f1df913_13 e :=
  conflict_iff check_eb769f1df913_13 e
example : tests check_eb769f1df913_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第二十二条（节选）　饮用水水源管理机构不得利用饮用水水源从事与供水、保护水源无关的活动。
直接禁止行为
-/
def check_eb769f1df913_22 : Rule := ⟨.direct, "饮用水水源管理机构", "", "利用饮用水水源从事与供水、保护水源无关的活动"⟩
theorem rule_eb769f1df913_22 (e : Evidence) :
    review check_eb769f1df913_22 e = .conflict ↔ conflictFacts check_eb769f1df913_22 e :=
  conflict_iff check_eb769f1df913_22 e
example : tests check_eb769f1df913_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
