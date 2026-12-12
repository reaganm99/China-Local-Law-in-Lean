import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四条（节选）　立法不得与宪法、法律、行政法规和本省的地方性法规相抵触。
直接禁止行为
-/
def check_5d22049e413e_4 : Rule := ⟨.direct, "立法", "", "与宪法、法律、行政法规和本省的地方性法规相抵触"⟩
theorem rule_5d22049e413e_4 (e : Evidence) :
    review check_5d22049e413e_4 e = .conflict ↔ conflictFacts check_5d22049e413e_4 e :=
  conflict_iff check_5d22049e413e_4 e
example : tests check_5d22049e413e_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870
原文节选
第三十条（节选）　在保修期内，不得暂停供热。
直接禁止行为
-/
def check_f36863c622a0_30 : Rule := ⟨.direct, "在保修期内，", "", "暂停供热"⟩
theorem rule_f36863c622a0_30 (e : Evidence) :
    review check_f36863c622a0_30 e = .conflict ↔ conflictFacts check_f36863c622a0_30 e :=
  conflict_iff check_f36863c622a0_30 e
example : tests check_f36863c622a0_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十一条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_91534527b6ac_21 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_91534527b6ac_21 (e : Evidence) :
    review check_91534527b6ac_21 e = .conflict ↔ conflictFacts check_91534527b6ac_21 e :=
  conflict_iff check_91534527b6ac_21 e
example : tests check_91534527b6ac_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第二十七条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_91534527b6ac_27 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_91534527b6ac_27 (e : Evidence) :
    review check_91534527b6ac_27 e = .conflict ↔ conflictFacts check_91534527b6ac_27 e :=
  conflict_iff check_91534527b6ac_27 e
example : tests check_91534527b6ac_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0
原文节选
第二十六条（节选）　依法建设并已投入使用的停车场，不得擅自停止使用或者改变用途。
擅自行为限制
-/
def check_5ddcb8b48d9d_26 : Rule := ⟨.unilateral, "依法建设并已投入使用的停车场，", "擅自", "停止使用或者改变用途"⟩
theorem rule_5ddcb8b48d9d_26 (e : Evidence) :
    review check_5ddcb8b48d9d_26 e = .conflict ↔ conflictFacts check_5ddcb8b48d9d_26 e :=
  conflict_iff check_5ddcb8b48d9d_26 e
example : tests check_5ddcb8b48d9d_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十二条（节选）　禁止擅自将公益性公墓改变为经营性公墓。
擅自行为限制
-/
def check_2973d5493536_12 : Rule := ⟨.unilateral, "", "擅自", "将公益性公墓改变为经营性公墓"⟩
theorem rule_2973d5493536_12 (e : Evidence) :
    review check_2973d5493536_12 e = .conflict ↔ conflictFacts check_2973d5493536_12 e :=
  conflict_iff check_2973d5493536_12 e
example : tests check_2973d5493536_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第十九条（节选）　禁止其他单位和个人从事遗体接运服务。
直接禁止行为
-/
def check_2973d5493536_19 : Rule := ⟨.direct, "", "", "其他单位和个人从事遗体接运服务"⟩
theorem rule_2973d5493536_19 (e : Evidence) :
    review check_2973d5493536_19 e = .conflict ↔ conflictFacts check_2973d5493536_19 e :=
  conflict_iff check_2973d5493536_19 e
example : tests check_2973d5493536_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第二十二条（节选）　不得高音播放或者吹奏哀乐妨碍他人正常工作和生活。
直接禁止行为
-/
def check_2973d5493536_22 : Rule := ⟨.direct, "", "", "高音播放或者吹奏哀乐妨碍他人正常工作和生活"⟩
theorem rule_2973d5493536_22 (e : Evidence) :
    review check_2973d5493536_22 e = .conflict ↔ conflictFacts check_2973d5493536_22 e :=
  conflict_iff check_2973d5493536_22 e
example : tests check_2973d5493536_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第二十三条（节选）　禁止制造、销售封建迷信丧葬用品和棺材等土葬用品。
直接禁止行为
-/
def check_2973d5493536_23 : Rule := ⟨.direct, "", "", "制造、销售封建迷信丧葬用品和棺材等土葬用品"⟩
theorem rule_2973d5493536_23 (e : Evidence) :
    review check_2973d5493536_23 e = .conflict ↔ conflictFacts check_2973d5493536_23 e :=
  conflict_iff check_2973d5493536_23 e
example : tests check_2973d5493536_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市渔港和海洋渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370
原文节选
第三十条（节选）　海洋渔业船舶航行和作业，不得超越核准的航区和抗风等级。
直接禁止行为
-/
def check_2a5e490a7b2b_30 : Rule := ⟨.direct, "海洋渔业船舶航行和作业，", "", "超越核准的航区和抗风等级"⟩
theorem rule_2a5e490a7b2b_30 (e : Evidence) :
    review check_2a5e490a7b2b_30 e = .conflict ↔ conflictFacts check_2a5e490a7b2b_30 e :=
  conflict_iff check_2a5e490a7b2b_30 e
example : tests check_2a5e490a7b2b_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第十一条（节选）　电动自行车废旧蓄电池按照固体废物依法管理，禁止随意丢弃。
直接禁止行为
-/
def check_0e10219e9434_11 : Rule := ⟨.direct, "电动自行车废旧蓄电池按照固体废物依法管理，", "", "随意丢弃"⟩
theorem rule_0e10219e9434_11 (e : Evidence) :
    review check_0e10219e9434_11 e = .conflict ↔ conflictFacts check_0e10219e9434_11 e :=
  conflict_iff check_0e10219e9434_11 e
example : tests check_0e10219e9434_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
原文节选
第二十条（节选）　禁止买卖、伪造和变造电动自行车号牌、行驶证。
直接禁止行为
-/
def check_0e10219e9434_20 : Rule := ⟨.direct, "", "", "买卖、伪造和变造电动自行车号牌、行驶证"⟩
theorem rule_0e10219e9434_20 (e : Evidence) :
    review check_0e10219e9434_20 e = .conflict ↔ conflictFacts check_0e10219e9434_20 e :=
  conflict_iff check_0e10219e9434_20 e
example : tests check_0e10219e9434_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十三条（节选）　禁养区内禁止从事畜禽养殖场、养殖专业户的养殖活动；
直接禁止行为
-/
def check_52fbd9d273eb_13 : Rule := ⟨.direct, "禁养区内", "", "从事畜禽养殖场、养殖专业户的养殖活动"⟩
theorem rule_52fbd9d273eb_13 (e : Evidence) :
    review check_52fbd9d273eb_13 e = .conflict ↔ conflictFacts check_52fbd9d273eb_13 e :=
  conflict_iff check_52fbd9d273eb_13 e
example : tests check_52fbd9d273eb_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第二十一条（节选）　粪肥用量不得超出土地的消纳能力。
直接禁止行为
-/
def check_52fbd9d273eb_21 : Rule := ⟨.direct, "粪肥用量", "", "超出土地的消纳能力"⟩
theorem rule_52fbd9d273eb_21 (e : Evidence) :
    review check_52fbd9d273eb_21 e = .conflict ↔ conflictFacts check_52fbd9d273eb_21 e :=
  conflict_iff check_52fbd9d273eb_21 e
example : tests check_52fbd9d273eb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
