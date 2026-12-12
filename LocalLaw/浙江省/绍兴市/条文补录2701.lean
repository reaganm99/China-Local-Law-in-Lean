import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第六条（节选）　在古香榧群保护范围内进行建设活动的，建设、施工等单位应当采取保护措施，避免古榧树以及周围景物、植被、地形地貌、文物古迹等受到损害。
明示途径核对
-/
def check_f2245953167f_6 : Rule := ⟨"在古香榧群保护范围内进行建设活动的，建设、施工等单位", .means, "采取", "保护措施", "避免古榧树以及周围景物、植被、地形地貌、文物古迹等受到损害"⟩
theorem rule_f2245953167f_6 (e : Evidence) :
    review check_f2245953167f_6 e = .met ↔ fulfilled check_f2245953167f_6 e :=
  met_iff check_f2245953167f_6 e
example : tests check_f2245953167f_6 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第十四条（节选）　古城保护相关规划应当与土地利用总体规划、环境保护规划等其他规划相衔接，
衔接关系核对
-/
def check_d94837381a7b_14 : Rule := ⟨"古城保护相关规划", .relation, "与", "土地利用总体规划、环境保护规划等其他规划", "相衔接"⟩
theorem rule_d94837381a7b_14 (e : Evidence) :
    review check_d94837381a7b_14 e = .met ↔ fulfilled check_d94837381a7b_14 e :=
  met_iff check_d94837381a7b_14 e
example : tests check_d94837381a7b_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当按照规定为退休人才服务经济社会发展提供支持和便利，
遵照依据核对
-/
def check_cfb2d66d102a_35 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "规定为退休人才服务经济社会发展", "提供支持和便利"⟩
theorem rule_cfb2d66d102a_35 (e : Evidence) :
    review check_cfb2d66d102a_35 e = .met ↔ fulfilled check_cfb2d66d102a_35 e :=
  met_iff check_cfb2d66d102a_35 e
example : tests check_cfb2d66d102a_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第八条（节选）　城市轨道交通的出入口、通风亭、冷却塔、无障碍电梯等设施应当与周边建筑、环境、风貌相协调，
协调关系核对
-/
def check_1cd8e404c84f_8 : Rule := ⟨"城市轨道交通的出入口、通风亭、冷却塔、无障碍电梯等设施", .relation, "与", "周边建筑、环境、风貌", "相协调"⟩
theorem rule_1cd8e404c84f_8 (e : Evidence) :
    review check_1cd8e404c84f_8 e = .met ↔ fulfilled check_1cd8e404c84f_8 e :=
  met_iff check_1cd8e404c84f_8 e
example : tests check_1cd8e404c84f_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第九条（节选）　工业园区（开发区）应当按照生态环境主管部门的要求安装大气污染监测设施，
遵照依据核对
-/
def check_94a8a79196ed_9 : Rule := ⟨"工业园区（开发区）", .source, "按照", "生态环境主管部门的要求", "安装大气污染监测设施"⟩
theorem rule_94a8a79196ed_9 (e : Evidence) :
    review check_94a8a79196ed_9 e = .met ↔ fulfilled check_94a8a79196ed_9 e :=
  met_iff check_94a8a79196ed_9 e
example : tests check_94a8a79196ed_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b37cbc33373
原文节选
第十三条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当按照定期排查、随机抽查、重点检查等方式，对排放大气污染物的单位和其他生产经营者开展监督检查。
遵照依据核对
-/
def check_94a8a79196ed_13 : Rule := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", .source, "按照", "定期排查、随机抽查、重点检查等方式", "对排放大气污染物的单位和其他生产经营者开展监督检查"⟩
theorem rule_94a8a79196ed_13 (e : Evidence) :
    review check_94a8a79196ed_13 e = .met ↔ fulfilled check_94a8a79196ed_13 e :=
  met_iff check_94a8a79196ed_13 e
example : tests check_94a8a79196ed_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十八条（节选）　大运河世界文化遗产核心区、缓冲区内的建设项目的选址、布局、高度、体量、造型、风格和色调等，应当与大运河世界文化遗产景观环境相协调；
协调关系核对
-/
def check_635aa00eeb3c_18 : Rule := ⟨"大运河世界文化遗产核心区、缓冲区内的建设项目的选址、布局、高度、体量、造型、风格和色调等，", .relation, "与", "大运河世界文化遗产景观环境", "相协调"⟩
theorem rule_635aa00eeb3c_18 (e : Evidence) :
    review check_635aa00eeb3c_18 e = .met ↔ fulfilled check_635aa00eeb3c_18 e :=
  met_iff check_635aa00eeb3c_18 e
example : tests check_635aa00eeb3c_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第七条（节选）　养老服务设施专项规划应当与卫生健康事业发展等专项规划相衔接，
衔接关系核对
-/
def check_289913d1a614_7 : Rule := ⟨"养老服务设施专项规划", .relation, "与", "卫生健康事业发展等专项规划", "相衔接"⟩
theorem rule_289913d1a614_7 (e : Evidence) :
    review check_289913d1a614_7 e = .met ↔ fulfilled check_289913d1a614_7 e :=
  met_iff check_289913d1a614_7 e
example : tests check_289913d1a614_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十三条（节选）　市和县（市、区）人民政府应当按照国家和省的统一部署推进长期护理保险制度，为符合条件的老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金保障。
遵照依据核对
-/
def check_289913d1a614_23 : Rule := ⟨"市和县（市、区）人民政府", .source, "按照", "国家和省的统一部署推进长期护理保险制度", "为符合条件的老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金保障"⟩
theorem rule_289913d1a614_23 (e : Evidence) :
    review check_289913d1a614_23 e = .met ↔ fulfilled check_289913d1a614_23 e :=
  met_iff check_289913d1a614_23 e
example : tests check_289913d1a614_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第二十七条（节选）　户外广告设施及非广告的招牌、灯箱、电子显示牌等其他户外设施的设置应当与村庄风貌相协调。
协调关系核对
-/
def check_bdb1d17e94fa_27 : Rule := ⟨"户外广告设施及非广告的招牌、灯箱、电子显示牌等其他户外设施的设置", .relation, "与", "村庄风貌", "相协调"⟩
theorem rule_bdb1d17e94fa_27 (e : Evidence) :
    review check_bdb1d17e94fa_27 e = .met ↔ fulfilled check_bdb1d17e94fa_27 e :=
  met_iff check_bdb1d17e94fa_27 e
example : tests check_bdb1d17e94fa_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752af6319004ce
原文节选
第三十三条（节选）　县（市、区）住房和城乡建设部门应当根据本地实际情况组织编制和定期更新农村住房设计通用图集，
遵照依据核对
-/
def check_bdb1d17e94fa_33 : Rule := ⟨"县（市、区）住房和城乡建设部门", .source, "根据", "本地实际情况", "组织编制和定期更新农村住房设计通用图集"⟩
theorem rule_bdb1d17e94fa_33 (e : Evidence) :
    review check_bdb1d17e94fa_33 e = .met ↔ fulfilled check_bdb1d17e94fa_33 e :=
  met_iff check_bdb1d17e94fa_33 e
example : tests check_bdb1d17e94fa_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十二条（节选）　国土空间规划的编制和实施以及重大基础设施建设等，应当按照维持水系自然形态和增强水体流动性的要求，保持自然水系结构的完整性。
遵照依据核对
-/
def check_28af1bb4ab61_22 : Rule := ⟨"国土空间规划的编制和实施以及重大基础设施建设等，", .source, "按照", "维持水系自然形态和增强水体流动性的要求", "保持自然水系结构的完整性"⟩
theorem rule_28af1bb4ab61_22 (e : Evidence) :
    review check_28af1bb4ab61_22 e = .met ↔ fulfilled check_28af1bb4ab61_22 e :=
  met_iff check_28af1bb4ab61_22 e
example : tests check_28af1bb4ab61_22 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3841970f91
原文节选
第二十三条（节选）　土地开发利用应当按照有关法律法规和技术标准要求，留足河道、湖泊和滨河地带的管理和保护范围，
遵照依据核对
-/
def check_28af1bb4ab61_23 : Rule := ⟨"土地开发利用", .source, "按照", "有关法律法规和技术标准要求", "留足河道、湖泊和滨河地带的管理和保护范围"⟩
theorem rule_28af1bb4ab61_23 (e : Evidence) :
    review check_28af1bb4ab61_23 e = .met ↔ fulfilled check_28af1bb4ab61_23 e :=
  met_iff check_28af1bb4ab61_23 e
example : tests check_28af1bb4ab61_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绍兴市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce087dc63bfa
原文节选
第三条（节选）　业主委员会、物业服务人应当依照《中国共产党章程》建立党的基层组织，
遵照依据核对
-/
def check_c234ef54cf3c_3 : Rule := ⟨"业主委员会、物业服务人", .source, "依照", "《中国共产党章程》", "建立党的基层组织"⟩
theorem rule_c234ef54cf3c_3 (e : Evidence) :
    review check_c234ef54cf3c_3 e = .met ↔ fulfilled check_c234ef54cf3c_3 e :=
  met_iff check_c234ef54cf3c_3 e
example : tests check_c234ef54cf3c_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
