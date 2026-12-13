import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第九条（节选）　市、县（区）人民政府、乡（镇）人民政府、街道办事处应当贯彻总体国家安全观，
正向行为及其限定核对
-/
def check_22bdd2e2cd33_9 : Rule :=
  ⟨"市、县（区）人民政府、乡（镇）人民政府、街道办事处", .duty, none, "贯彻", "总体国家安全观"⟩
theorem rule_22bdd2e2cd33_9 (e : Evidence) :
    review check_22bdd2e2cd33_9 e = .fulfilled ∨ review check_22bdd2e2cd33_9 e = .exercised ∨
      review check_22bdd2e2cd33_9 e = .prohibited ↔ occurred check_22bdd2e2cd33_9 e :=
  event_iff check_22bdd2e2cd33_9 e
example : tests check_22bdd2e2cd33_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十六条（节选）　城市绿化工程的设计，应当体现民族风格和地方特色。
正向行为及其限定核对
-/
def check_97f37fe3d4c7_16 : Rule :=
  ⟨"城市绿化工程的设计，", .duty, none, "体现", "民族风格和地方特色"⟩
theorem rule_97f37fe3d4c7_16 (e : Evidence) :
    review check_97f37fe3d4c7_16 e = .fulfilled ∨ review check_97f37fe3d4c7_16 e = .exercised ∨
      review check_97f37fe3d4c7_16 e = .prohibited ↔ occurred check_97f37fe3d4c7_16 e :=
  event_iff check_97f37fe3d4c7_16 e
example : tests check_97f37fe3d4c7_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十五条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_7e072be06668_15 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_7e072be06668_15 (e : Evidence) :
    review check_7e072be06668_15 e = .fulfilled ∨ review check_7e072be06668_15 e = .exercised ∨
      review check_7e072be06668_15 e = .prohibited ↔ occurred check_7e072be06668_15 e :=
  event_iff check_7e072be06668_15 e
example : tests check_7e072be06668_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
原文节选
第十七条（节选）　公民应当维护交通秩序，
正向行为及其限定核对
-/
def check_7e072be06668_17 : Rule :=
  ⟨"公民", .duty, none, "维护", "交通秩序"⟩
theorem rule_7e072be06668_17 (e : Evidence) :
    review check_7e072be06668_17 e = .fulfilled ∨ review check_7e072be06668_17 e = .exercised ∨
      review check_7e072be06668_17 e = .prohibited ↔ occurred check_7e072be06668_17 e :=
  event_iff check_7e072be06668_17 e
example : tests check_7e072be06668_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十四条（节选）　提出的地方性法规草案的规定与市人民代表大会及其常务委员会制定的其他地方性法规的相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_c9885e79679d_64 : Rule :=
  ⟨"提出的地方性法规草案的规定与市人民代表大会及其常务委员会制定的其他地方性法规的相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_c9885e79679d_64 (e : Evidence) :
    review check_c9885e79679d_64 e = .fulfilled ∨ review check_c9885e79679d_64 e = .exercised ∨
      review check_c9885e79679d_64 e = .prohibited ↔ occurred check_c9885e79679d_64 e :=
  event_iff check_c9885e79679d_64 e
example : tests check_c9885e79679d_64 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第二十一条（节选）　不可移动红色文化资源应当确定保护责任人。
正向行为及其限定核对
-/
def check_5b6f965d9a34_21 : Rule :=
  ⟨"不可移动红色文化资源", .duty, none, "确定", "保护责任人"⟩
theorem rule_5b6f965d9a34_21 (e : Evidence) :
    review check_5b6f965d9a34_21 e = .fulfilled ∨ review check_5b6f965d9a34_21 e = .exercised ∨
      review check_5b6f965d9a34_21 e = .prohibited ↔ occurred check_5b6f965d9a34_21 e :=
  event_iff check_5b6f965d9a34_21 e
example : tests check_5b6f965d9a34_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第十二条（节选）　向羊卓雍错保护范围内及主要入湖河流排放的水污染物，应当达到国家和自治区规定的排放标准。
正向行为及其限定核对
-/
def check_0a781e34c219_12 : Rule :=
  ⟨"向羊卓雍错保护范围内及主要入湖河流排放的水污染物，", .duty, none, "达到", "国家和自治区规定的排放标准"⟩
theorem rule_0a781e34c219_12 (e : Evidence) :
    review check_0a781e34c219_12 e = .fulfilled ∨ review check_0a781e34c219_12 e = .exercised ∨
      review check_0a781e34c219_12 e = .prohibited ↔ occurred check_0a781e34c219_12 e :=
  event_iff check_0a781e34c219_12 e
example : tests check_0a781e34c219_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第三十二条（节选）　在雅鲁藏布江流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_c45053ce1cc2_32 : Rule :=
  ⟨"在雅鲁藏布江流域新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_c45053ce1cc2_32 (e : Evidence) :
    review check_c45053ce1cc2_32 e = .fulfilled ∨ review check_c45053ce1cc2_32 e = .exercised ∨
      review check_c45053ce1cc2_32 e = .prohibited ↔ occurred check_c45053ce1cc2_32 e :=
  event_iff check_c45053ce1cc2_32 e
example : tests check_c45053ce1cc2_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
