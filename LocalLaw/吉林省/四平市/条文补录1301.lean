import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
原文节选
第十条（节选）　禁止违法将城市垃圾、工业固体废物等向乡村转移。
直接禁止行为
-/
def check_89e75b2d1ba3_10 : Rule := ⟨.direct, "", "", "违法将城市垃圾、工业固体废物等向乡村转移"⟩
theorem rule_89e75b2d1ba3_10 (e : Evidence) :
    review check_89e75b2d1ba3_10 e = .conflict ↔ conflictFacts check_89e75b2d1ba3_10 e :=
  conflict_iff check_89e75b2d1ba3_10 e
example : tests check_89e75b2d1ba3_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第五条（节选）　制定地方性法规不得同宪法、法律、行政法规和本省地方性法规相抵触。
直接禁止行为
-/
def check_3315e9bdf69c_5 : Rule := ⟨.direct, "制定地方性法规", "", "同宪法、法律、行政法规和本省地方性法规相抵触"⟩
theorem rule_3315e9bdf69c_5 (e : Evidence) :
    review check_3315e9bdf69c_5 e = .conflict ↔ conflictFacts check_3315e9bdf69c_5 e :=
  conflict_iff check_3315e9bdf69c_5 e
example : tests check_3315e9bdf69c_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十五条（节选）　禁止在合租屋、单位集体宿舍以及小区楼道、楼顶、开放式阳台、一楼花园、车库等区域饲养犬只。
直接禁止行为
-/
def check_039b165116c3_15 : Rule := ⟨.direct, "", "", "在合租屋、单位集体宿舍以及小区楼道、楼顶、开放式阳台、一楼花园、车库等区域饲养犬只"⟩
theorem rule_039b165116c3_15 (e : Evidence) :
    review check_039b165116c3_15 e = .conflict ↔ conflictFacts check_039b165116c3_15 e :=
  conflict_iff check_039b165116c3_15 e
example : tests check_039b165116c3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第十六条（节选）　禁止遗弃、虐待犬只。
直接禁止行为
-/
def check_039b165116c3_16 : Rule := ⟨.direct, "", "", "遗弃、虐待犬只"⟩
theorem rule_039b165116c3_16 (e : Evidence) :
    review check_039b165116c3_16 e = .conflict ↔ conflictFacts check_039b165116c3_16 e :=
  conflict_iff check_039b165116c3_16 e
example : tests check_039b165116c3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十二条（节选）　在城市集中供热管网覆盖区域内,不得新建分散燃煤供热锅炉。
直接禁止行为
-/
def check_efd72403a056_12 : Rule := ⟨.direct, "在城市集中供热管网覆盖区域内,", "", "新建分散燃煤供热锅炉"⟩
theorem rule_efd72403a056_12 (e : Evidence) :
    review check_efd72403a056_12 e = .conflict ↔ conflictFacts check_efd72403a056_12 e :=
  conflict_iff check_efd72403a056_12 e
example : tests check_efd72403a056_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第十四条（节选）　热生产企业和热经营企业不得擅自提高或变相提高供热价格。
擅自行为限制
-/
def check_efd72403a056_14 : Rule := ⟨.unilateral, "热生产企业和热经营企业", "擅自", "提高或变相提高供热价格"⟩
theorem rule_efd72403a056_14 (e : Evidence) :
    review check_efd72403a056_14 e = .conflict ↔ conflictFacts check_efd72403a056_14 e :=
  conflict_iff check_efd72403a056_14 e
example : tests check_efd72403a056_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
原文节选
第十三条（节选）　禁止任何单位和个人向南河、北河、植物园、南湖公园等河道、湖泊的水域内倾倒、抛洒废油、污水、固体废物等。
直接禁止行为
-/
def check_9322af48ef0a_13 : Rule := ⟨.direct, "", "", "任何单位和个人向南河、北河、植物园、南湖公园等河道、湖泊的水域内倾倒、抛洒废油、污水、固体废物等"⟩
theorem rule_9322af48ef0a_13 (e : Evidence) :
    review check_9322af48ef0a_13 e = .conflict ↔ conflictFacts check_9322af48ef0a_13 e :=
  conflict_iff check_9322af48ef0a_13 e
example : tests check_9322af48ef0a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
原文节选
第九条（节选）　城市绿地系统规划和城市绿地控制线不得任意调整。
直接禁止行为
-/
def check_3161adc50523_9 : Rule := ⟨.direct, "城市绿地系统规划和城市绿地控制线", "", "任意调整"⟩
theorem rule_3161adc50523_9 (e : Evidence) :
    review check_3161adc50523_9 e = .conflict ↔ conflictFacts check_3161adc50523_9 e :=
  conflict_iff check_3161adc50523_9 e
example : tests check_3161adc50523_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市小广告发布管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410a6ba7748ec
原文节选
第六条（节选）　禁止以刻画、喷涂、胶贴等难以清除的方式发布小广告。
直接禁止行为
-/
def check_c4fd5cca57f8_6 : Rule := ⟨.direct, "", "", "以刻画、喷涂、胶贴等难以清除的方式发布小广告"⟩
theorem rule_c4fd5cca57f8_6 (e : Evidence) :
    review check_c4fd5cca57f8_6 e = .conflict ↔ conflictFacts check_c4fd5cca57f8_6 e :=
  conflict_iff check_c4fd5cca57f8_6 e
example : tests check_c4fd5cca57f8_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第十四条（节选）　物业服务人不得在服务合同中违法约定收费项目；
直接禁止行为
-/
def check_b7b2a3de0bfb_14 : Rule := ⟨.direct, "物业服务人", "", "在服务合同中违法约定收费项目"⟩
theorem rule_b7b2a3de0bfb_14 (e : Evidence) :
    review check_b7b2a3de0bfb_14 e = .conflict ↔ conflictFacts check_b7b2a3de0bfb_14 e :=
  conflict_iff check_b7b2a3de0bfb_14 e
example : tests check_b7b2a3de0bfb_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第十条（节选）　禁止在水库淹没区土地上耕种。
直接禁止行为
-/
def check_5058bfab234b_10 : Rule := ⟨.direct, "", "", "在水库淹没区土地上耕种"⟩
theorem rule_5058bfab234b_10 (e : Evidence) :
    review check_5058bfab234b_10 e = .conflict ↔ conflictFacts check_5058bfab234b_10 e :=
  conflict_iff check_5058bfab234b_10 e
example : tests check_5058bfab234b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十七条（节选）　禁止在城市道路停车泊位以外的人行道上停车。
直接禁止行为
-/
def check_c5f4d9d4e108_17 : Rule := ⟨.direct, "", "", "在城市道路停车泊位以外的人行道上停车"⟩
theorem rule_c5f4d9d4e108_17 (e : Evidence) :
    review check_c5f4d9d4e108_17 e = .conflict ↔ conflictFacts check_c5f4d9d4e108_17 e :=
  conflict_iff check_c5f4d9d4e108_17 e
example : tests check_c5f4d9d4e108_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十九条（节选）　城市道路外，禁止在消防车通道或者广场、绿地等其他公共场所停车。
直接禁止行为
-/
def check_c5f4d9d4e108_19 : Rule := ⟨.direct, "城市道路外，", "", "在消防车通道或者广场、绿地等其他公共场所停车"⟩
theorem rule_c5f4d9d4e108_19 (e : Evidence) :
    review check_c5f4d9d4e108_19 e = .conflict ↔ conflictFacts check_c5f4d9d4e108_19 e :=
  conflict_iff check_c5f4d9d4e108_19 e
example : tests check_c5f4d9d4e108_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
原文节选
第十九条（节选）　禁止以歪曲、贬损、丑化等不当方式利用红色文化遗产。
直接禁止行为
-/
def check_acbcc32b65b7_19 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化等不当方式利用红色文化遗产"⟩
theorem rule_acbcc32b65b7_19 (e : Evidence) :
    review check_acbcc32b65b7_19 e = .conflict ↔ conflictFacts check_acbcc32b65b7_19 e :=
  conflict_iff check_acbcc32b65b7_19 e
example : tests check_acbcc32b65b7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第九条（节选）　禁养区内不得新建、扩建畜禽养殖场、养殖小区。
直接禁止行为
-/
def check_de4a95e35f95_9 : Rule := ⟨.direct, "禁养区内", "", "新建、扩建畜禽养殖场、养殖小区"⟩
theorem rule_de4a95e35f95_9 (e : Evidence) :
    review check_de4a95e35f95_9 e = .conflict ↔ conflictFacts check_de4a95e35f95_9 e :=
  conflict_iff check_de4a95e35f95_9 e
example : tests check_de4a95e35f95_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
