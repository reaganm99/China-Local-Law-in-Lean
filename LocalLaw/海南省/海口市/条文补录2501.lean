import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第八条（节选）　在万绿园内举办群众性活动必须依法办理相关手续。
行动合法性核对
-/
def check_3e6b904af512_8 : Rule := ⟨"在万绿园内举办群众性活动", .lawful, "依法", "办理相关手续"⟩
theorem rule_3e6b904af512_8 (e : Evidence) :
    review check_3e6b904af512_8 e = .met ↔ fulfilled check_3e6b904af512_8 e :=
  met_iff check_3e6b904af512_8 e
example : tests check_3e6b904af512_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第二十一条（节选）　市人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_7088bbed4a44_21 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_7088bbed4a44_21 (e : Evidence) :
    review check_7088bbed4a44_21 e = .met ↔ fulfilled check_7088bbed4a44_21 e :=
  met_iff check_7088bbed4a44_21 e
example : tests check_7088bbed4a44_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十四条（节选）　公园地下空间的公益性开发利用应当合理利用土地资源、确保植物正常生长、确保公园游园功能正常发挥。
办理程度核对
-/
def check_91a3e2e534f7_14 : Rule := ⟨"公园地下空间的公益性开发利用", .quality, "合理", "利用土地资源、确保植物正常生长、确保公园游园功能正常发挥"⟩
theorem rule_91a3e2e534f7_14 (e : Evidence) :
    review check_91a3e2e534f7_14 e = .met ↔ fulfilled check_91a3e2e534f7_14 e :=
  met_iff check_91a3e2e534f7_14 e
example : tests check_91a3e2e534f7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第二十三条（节选）　公园内应当按照规划要求设置公益服务设施，
行动与明示依据核对
-/
def check_91a3e2e534f7_23 : Rule := ⟨"公园内", .reference, "按照规划要求", "设置公益服务设施"⟩
theorem rule_91a3e2e534f7_23 (e : Evidence) :
    review check_91a3e2e534f7_23 e = .met ↔ fulfilled check_91a3e2e534f7_23 e :=
  met_iff check_91a3e2e534f7_23 e
example : tests check_91a3e2e534f7_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市农村人居环境整治规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca
原文节选
第十九条（节选）　电力、通信、广播电视等杆架和管线，应当规范设置、标识产权，
办理程度核对
-/
def check_11d69a996a9d_19 : Rule := ⟨"电力、通信、广播电视等杆架和管线，", .quality, "规范", "设置、标识产权"⟩
theorem rule_11d69a996a9d_19 (e : Evidence) :
    review check_11d69a996a9d_19 e = .met ↔ fulfilled check_11d69a996a9d_19 e :=
  met_iff check_11d69a996a9d_19 e
example : tests check_11d69a996a9d_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十一条（节选）　编制立法规划和年度立法计划，应当认真研究人大代表议案和建议，
办理程度核对
-/
def check_8857ef91bd5b_11 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究人大代表议案和建议"⟩
theorem rule_8857ef91bd5b_11 (e : Evidence) :
    review check_8857ef91bd5b_11 e = .met ↔ fulfilled check_8857ef91bd5b_11 e :=
  met_iff check_8857ef91bd5b_11 e
example : tests check_8857ef91bd5b_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十三条（节选）　自然资源和规划、住房和城乡建设、旅游和文化、综合行政执法等部门应当严格执行保护规划，
办理程度核对
-/
def check_606fdc3be4c2_13 : Rule := ⟨"自然资源和规划、住房和城乡建设、旅游和文化、综合行政执法等部门", .quality, "严格", "执行保护规划"⟩
theorem rule_606fdc3be4c2_13 (e : Evidence) :
    review check_606fdc3be4c2_13 e = .met ↔ fulfilled check_606fdc3be4c2_13 e :=
  met_iff check_606fdc3be4c2_13 e
example : tests check_606fdc3be4c2_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1
原文节选
第二十三条（节选）　养护责任人应当按照养护技术标准对古树名木及古树后续资源进行养护，
行动与明示依据核对
-/
def check_d1ddec3364b8_23 : Rule := ⟨"养护责任人", .reference, "按照养护技术标准", "对古树名木及古树后续资源进行养护"⟩
theorem rule_d1ddec3364b8_23 (e : Evidence) :
    review check_d1ddec3364b8_23 e = .met ↔ fulfilled check_d1ddec3364b8_23 e :=
  met_iff check_d1ddec3364b8_23 e
example : tests check_d1ddec3364b8_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市噪声污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7
原文节选
第七条（节选）　新建、改建、扩建可能产生噪声污染的建设项目，应当依法进行环境影响评价。
行动合法性核对
-/
def check_c6b1965e2153_7 : Rule := ⟨"新建、改建、扩建可能产生噪声污染的建设项目，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_c6b1965e2153_7 (e : Evidence) :
    review check_c6b1965e2153_7 e = .met ↔ fulfilled check_c6b1965e2153_7 e :=
  met_iff check_c6b1965e2153_7 e
example : tests check_c6b1965e2153_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第四十六条（节选）　进入市区的电力和通信线路走廊应当按照城市规划的要求统筹安排建设。
行动与明示依据核对
-/
def check_bfbbf9ab7d58_46 : Rule := ⟨"进入市区的电力和通信线路走廊", .reference, "按照城市规划的要求", "统筹安排建设"⟩
theorem rule_bfbbf9ab7d58_46 (e : Evidence) :
    review check_bfbbf9ab7d58_46 e = .met ↔ fulfilled check_bfbbf9ab7d58_46 e :=
  met_iff check_bfbbf9ab7d58_46 e
example : tests check_bfbbf9ab7d58_46 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市城市公共交通客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e
原文节选
第五条（节选）　市人民政府应当积极发展公交客运事业，
办理程度核对
-/
def check_11d0d8697cc2_5 : Rule := ⟨"市人民政府", .quality, "积极", "发展公交客运事业"⟩
theorem rule_11d0d8697cc2_5 (e : Evidence) :
    review check_11d0d8697cc2_5 e = .met ↔ fulfilled check_11d0d8697cc2_5 e :=
  met_iff check_11d0d8697cc2_5 e
example : tests check_11d0d8697cc2_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十四条（节选）　在城市绿线、紫线、蓝线等规划控制线范围内进行城市基础设施建设，需要调整城市绿线、紫线、蓝线等规划控制线的，应当依法办理审批手续。
行动合法性核对
-/
def check_4d59b310d134_14 : Rule := ⟨"在城市绿线、紫线、蓝线等规划控制线范围内进行城市基础设施建设，需要调整城市绿线、紫线、蓝线等规划控制线的，", .lawful, "依法", "办理审批手续"⟩
theorem rule_4d59b310d134_14 (e : Evidence) :
    review check_4d59b310d134_14 e = .met ↔ fulfilled check_4d59b310d134_14 e :=
  met_iff check_4d59b310d134_14 e
example : tests check_4d59b310d134_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市房地产中介服务管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7
原文节选
第二十条（节选）　房地产中介服务机构应当严格执行价格管理的法律、法规和规章，
办理程度核对
-/
def check_30a32e3b248e_20 : Rule := ⟨"房地产中介服务机构", .quality, "严格", "执行价格管理的法律、法规和规章"⟩
theorem rule_30a32e3b248e_20 (e : Evidence) :
    review check_30a32e3b248e_20 e = .met ↔ fulfilled check_30a32e3b248e_20 e :=
  met_iff check_30a32e3b248e_20 e
example : tests check_30a32e3b248e_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市江东新区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65
原文节选
第十三条（节选）　市、区人民政府及其有关部门应当优先保障建设资金，
行动优先性核对
-/
def check_12485d76007f_13 : Rule := ⟨"市、区人民政府及其有关部门", .priority, "优先", "保障建设资金"⟩
theorem rule_12485d76007f_13 (e : Evidence) :
    review check_12485d76007f_13 e = .met ↔ fulfilled check_12485d76007f_13 e :=
  met_iff check_12485d76007f_13 e
example : tests check_12485d76007f_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第十二条（节选）　管道燃气经营企业和燃气用户应当根据平等自愿、协商一致的原则签订供用气合同。
行动与明示依据核对
-/
def check_a85441047056_12 : Rule := ⟨"管道燃气经营企业和燃气用户", .reference, "根据平等自愿、协商一致的原则", "签订供用气合同"⟩
theorem rule_a85441047056_12 (e : Evidence) :
    review check_a85441047056_12 e = .met ↔ fulfilled check_a85441047056_12 e :=
  met_iff check_a85441047056_12 e
example : tests check_a85441047056_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第十二条（节选）　社会各界应当积极组织、参加各类科普活动。
办理程度核对
-/
def check_beea3571e9a6_12 : Rule := ⟨"社会各界", .quality, "积极", "组织、参加各类科普活动"⟩
theorem rule_beea3571e9a6_12 (e : Evidence) :
    review check_beea3571e9a6_12 e = .met ↔ fulfilled check_beea3571e9a6_12 e :=
  met_iff check_beea3571e9a6_12 e
example : tests check_beea3571e9a6_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第四条（节选）　相关镇人民政府应当依法做好龙塘饮用水水源保护相关工作。
行动合法性核对
-/
def check_c3860c10e9f3_4 : Rule := ⟨"相关镇人民政府", .lawful, "依法", "做好龙塘饮用水水源保护相关工作"⟩
theorem rule_c3860c10e9f3_4 (e : Evidence) :
    review check_c3860c10e9f3_4 e = .met ↔ fulfilled check_c3860c10e9f3_4 e :=
  met_iff check_c3860c10e9f3_4 e
example : tests check_c3860c10e9f3_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海口市龙塘饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696
原文节选
第二十三条（节选）　市国土资源、规划等行政主管部门应当严格控制龙塘饮用水水源保护区、准保护区内的规划用地和项目建设。
办理程度核对
-/
def check_c3860c10e9f3_23 : Rule := ⟨"市国土资源、规划等行政主管部门", .quality, "严格", "控制龙塘饮用水水源保护区、准保护区内的规划用地和项目建设"⟩
theorem rule_c3860c10e9f3_23 (e : Evidence) :
    review check_c3860c10e9f3_23 e = .met ↔ fulfilled check_c3860c10e9f3_23 e :=
  met_iff check_c3860c10e9f3_23 e
example : tests check_c3860c10e9f3_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
