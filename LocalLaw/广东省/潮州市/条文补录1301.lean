import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第四条（节选）　地方性法规不得与宪法、法律、行政法规和广东省制定的地方性法规相抵触。
直接禁止行为
-/
def check_03071e0ac407_4 : Rule := ⟨.direct, "地方性法规", "", "与宪法、法律、行政法规和广东省制定的地方性法规相抵触"⟩
theorem rule_03071e0ac407_4 (e : Evidence) :
    review check_03071e0ac407_4 e = .conflict ↔ conflictFacts check_03071e0ac407_4 e :=
  conflict_iff check_03071e0ac407_4 e
example : tests check_03071e0ac407_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第十六条（节选）　广场、公园和中心城区城市道路两侧的公共设施及临街建（构）筑物门窗、阳台、平台、观景台、天台、外墙、外走廊等不得堆放、吊挂、张贴有碍市容的物品。
直接禁止行为
-/
def check_33d3ab6c70fc_16 : Rule := ⟨.direct, "广场、公园和中心城区城市道路两侧的公共设施及临街建（构）筑物门窗、阳台、平台、观景台、天台、外墙、外走廊等", "", "堆放、吊挂、张贴有碍市容的物品"⟩
theorem rule_33d3ab6c70fc_16 (e : Evidence) :
    review check_33d3ab6c70fc_16 e = .conflict ↔ conflictFacts check_33d3ab6c70fc_16 e :=
  conflict_iff check_33d3ab6c70fc_16 e
example : tests check_33d3ab6c70fc_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第三十六条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_33d3ab6c70fc_36 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_33d3ab6c70fc_36 (e : Evidence) :
    review check_33d3ab6c70fc_36 e = .conflict ↔ conflictFacts check_33d3ab6c70fc_36 e :=
  conflict_iff check_33d3ab6c70fc_36 e
example : tests check_33d3ab6c70fc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第四十二条（节选）　禁止露天烧烤食品的时段和区域由县（区）人民政府划定并向社会公布。
直接禁止行为
-/
def check_33d3ab6c70fc_42 : Rule := ⟨.direct, "", "", "露天烧烤食品的时段和区域由县（区）人民政府划定并向社会公布"⟩
theorem rule_33d3ab6c70fc_42 (e : Evidence) :
    review check_33d3ab6c70fc_42 e = .conflict ↔ conflictFacts check_33d3ab6c70fc_42 e :=
  conflict_iff check_33d3ab6c70fc_42 e
example : tests check_33d3ab6c70fc_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第二十九条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传；
直接禁止行为
-/
def check_2b4f352f131a_29 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_2b4f352f131a_29 (e : Evidence) :
    review check_2b4f352f131a_29 e = .conflict ↔ conflictFacts check_2b4f352f131a_29 e :=
  conflict_iff check_2b4f352f131a_29 e
example : tests check_2b4f352f131a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第三十条（节选）　禁止以歪曲、贬损、丑化、低俗化等方式利用红色文化资源。
直接禁止行为
-/
def check_c27a8ab3f674_30 : Rule := ⟨.direct, "", "", "以歪曲、贬损、丑化、低俗化等方式利用红色文化资源"⟩
theorem rule_c27a8ab3f674_30 (e : Evidence) :
    review check_c27a8ab3f674_30 e = .conflict ↔ conflictFacts check_c27a8ab3f674_30 e :=
  conflict_iff check_c27a8ab3f674_30 e
example : tests check_c27a8ab3f674_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第三十二条（节选）　韩江干流和东溪、西溪、北溪等河道、分支流两岸五百米内山体为禁采区，禁止任何单位和个人在禁采区内进行采石开矿取土。
直接禁止行为
-/
def check_2c098f55f5e7_32 : Rule := ⟨.direct, "韩江干流和东溪、西溪、北溪等河道、分支流两岸五百米内山体为禁采区，", "", "任何单位和个人在禁采区内进行采石开矿取土"⟩
theorem rule_2c098f55f5e7_32 (e : Evidence) :
    review check_2c098f55f5e7_32 e = .conflict ↔ conflictFacts check_2c098f55f5e7_32 e :=
  conflict_iff check_2c098f55f5e7_32 e
example : tests check_2c098f55f5e7_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第二十二条（节选）　在黄冈河流域有供水功能水库的管理和保护范围内，不得从事网箱养殖和建设畜禽养殖场、养殖小区等污染水质的活动。
直接禁止行为
-/
def check_e2c06bf84c40_22 : Rule := ⟨.direct, "在黄冈河流域有供水功能水库的管理和保护范围内，", "", "从事网箱养殖和建设畜禽养殖场、养殖小区等污染水质的活动"⟩
theorem rule_e2c06bf84c40_22 (e : Evidence) :
    review check_e2c06bf84c40_22 e = .conflict ↔ conflictFacts check_e2c06bf84c40_22 e :=
  conflict_iff check_e2c06bf84c40_22 e
example : tests check_e2c06bf84c40_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第三十七条（节选）　禁止炸鱼、毒鱼、电鱼等破坏水生态环境的行为。
直接禁止行为
-/
def check_e2c06bf84c40_37 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电鱼等破坏水生态环境的行为"⟩
theorem rule_e2c06bf84c40_37 (e : Evidence) :
    review check_e2c06bf84c40_37 e = .conflict ↔ conflictFacts check_e2c06bf84c40_37 e :=
  conflict_iff check_e2c06bf84c40_37 e
example : tests check_e2c06bf84c40_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
