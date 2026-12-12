import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第五十条（节选）　法制委员会、有关专门委员会和常务委员会工作机构、办事机构，应当根据法规草案的内容，将法规草案发送相关领域的市人民代表大会代表、县（市）区人民代表大会常务委员会以及有关机关、组织和专家征求意见。
遵照依据核对
-/
def check_5d22049e413e_50 : Rule := ⟨"法制委员会、有关专门委员会和常务委员会工作机构、办事机构，", .source, "根据", "法规草案的内容", "将法规草案发送相关领域的市人民代表大会代表、县（市）区人民代表大会常务委员会以及有关机关、组织和专家征求意见"⟩
theorem rule_5d22049e413e_50 (e : Evidence) :
    review check_5d22049e413e_50 e = .met ↔ fulfilled check_5d22049e413e_50 e :=
  met_iff check_5d22049e413e_50 e
example : tests check_5d22049e413e_50 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a
原文节选
第八条（节选）　报纸、广播电视、网络等媒体和有关单位应当采取多种形式，积极宣传殡葬改革，
明示途径核对
-/
def check_2973d5493536_8 : Rule := ⟨"报纸、广播电视、网络等媒体和有关单位", .means, "采取", "多种形式", "积极宣传殡葬改革"⟩
theorem rule_2973d5493536_8 (e : Evidence) :
    review check_2973d5493536_8 e = .met ↔ fulfilled check_2973d5493536_8 e :=
  met_iff check_2973d5493536_8 e
example : tests check_2973d5493536_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第十六条（节选）　包装的材质、结构和成本应当与内装产品的质量、规格和成本相适应。
适应关系核对
-/
def check_9309fe406a6e_16 : Rule := ⟨"包装的材质、结构和成本", .relation, "与", "内装产品的质量、规格和成本", "相适应"⟩
theorem rule_9309fe406a6e_16 (e : Evidence) :
    review check_9309fe406a6e_16 e = .met ↔ fulfilled check_9309fe406a6e_16 e :=
  met_iff check_9309fe406a6e_16 e
example : tests check_9309fe406a6e_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534
原文节选
第二十八条（节选）　有害垃圾应当按照相关法律、法规的规定收集。
遵照依据核对
-/
def check_9309fe406a6e_28 : Rule := ⟨"有害垃圾", .source, "按照", "相关法律、法规的规定", "收集"⟩
theorem rule_9309fe406a6e_28 (e : Evidence) :
    review check_9309fe406a6e_28 e = .met ↔ fulfilled check_9309fe406a6e_28 e :=
  met_iff check_9309fe406a6e_28 e
example : tests check_9309fe406a6e_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《葫芦岛市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7
原文节选
第十一条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划相衔接，
衔接关系核对
-/
def check_52fbd9d273eb_11 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划", "相衔接"⟩
theorem rule_52fbd9d273eb_11 (e : Evidence) :
    review check_52fbd9d273eb_11 e = .met ↔ fulfilled check_52fbd9d273eb_11 e :=
  met_iff check_52fbd9d273eb_11 e
example : tests check_52fbd9d273eb_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
