import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第十条（节选）　编制青海湖景区规划，应当按照国家有关规定委托具有相应资质等级的专业规划设计单位承担。
行动与明示依据核对
-/
def check_ca7e241896f9_10 : Rule := ⟨"编制青海湖景区规划，", .reference, "按照国家有关规定", "委托具有相应资质等级的专业规划设计单位承担"⟩
theorem rule_ca7e241896f9_10 (e : Evidence) :
    review check_ca7e241896f9_10 e = .met ↔ fulfilled check_ca7e241896f9_10 e :=
  met_iff check_ca7e241896f9_10 e
example : tests check_ca7e241896f9_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第三十九条（节选）　乡、民族乡、镇人民代表大会代表应当认真履行代表职责，
办理程度核对
-/
def check_9b97a36c3f65_39 : Rule := ⟨"乡、民族乡、镇人民代表大会代表", .quality, "认真", "履行代表职责"⟩
theorem rule_9b97a36c3f65_39 (e : Evidence) :
    review check_9b97a36c3f65_39 e = .met ↔ fulfilled check_9b97a36c3f65_39 e :=
  met_iff check_9b97a36c3f65_39 e
example : tests check_9b97a36c3f65_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十二条（节选）　编制立法规划、立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_e847b4816944_12 : Rule := ⟨"编制立法规划、立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_e847b4816944_12 (e : Evidence) :
    review check_e847b4816944_12 e = .met ↔ fulfilled check_e847b4816944_12 e :=
  met_iff check_e847b4816944_12 e
example : tests check_e847b4816944_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第六十四条（节选）　省人民代表大会有关专门委员会、常务委员会工作机构应当提前参与有关地方性法规草案起草工作；
行动时效性核对
-/
def check_e847b4816944_64 : Rule := ⟨"省人民代表大会有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关地方性法规草案起草工作"⟩
theorem rule_e847b4816944_64 (e : Evidence) :
    review check_e847b4816944_64 e = .met ↔ fulfilled check_e847b4816944_64 e :=
  met_iff check_e847b4816944_64 e
example : tests check_e847b4816944_64 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286165af2081
原文节选
第十六条（节选）　常委会组成人员在外事活动中，应当严格遵守外事纪律，
办理程度核对
-/
def check_d11d357d96b4_16 : Rule := ⟨"常委会组成人员在外事活动中，", .quality, "严格", "遵守外事纪律"⟩
theorem rule_d11d357d96b4_16 (e : Evidence) :
    review check_d11d357d96b4_16 e = .met ↔ fulfilled check_d11d357d96b4_16 e :=
  met_iff check_d11d357d96b4_16 e
example : tests check_d11d357d96b4_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_e2000a668a9f_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_e2000a668a9f_5 (e : Evidence) :
    review check_e2000a668a9f_5 e = .met ↔ fulfilled check_e2000a668a9f_5 e :=
  met_iff check_e2000a668a9f_5 e
example : tests check_e2000a668a9f_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第二十三条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_b84ce2eb02a2_23 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_b84ce2eb02a2_23 (e : Evidence) :
    review check_b84ce2eb02a2_23 e = .met ↔ fulfilled check_b84ce2eb02a2_23 e :=
  met_iff check_b84ce2eb02a2_23 e
example : tests check_b84ce2eb02a2_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第十八条（节选）　人民调解员依法履行职务，受到非法干涉、打击报复的，司法行政机关和有关部门应当依法予以保护。
行动合法性核对
-/
def check_b40bb51e2733_18 : Rule := ⟨"人民调解员依法履行职务，受到非法干涉、打击报复的，司法行政机关和有关部门", .lawful, "依法", "予以保护"⟩
theorem rule_b40bb51e2733_18 (e : Evidence) :
    review check_b40bb51e2733_18 e = .met ↔ fulfilled check_b40bb51e2733_18 e :=
  met_iff check_b40bb51e2733_18 e
example : tests check_b40bb51e2733_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第十三条（节选）　各级人民政府应当依法保障少数民族的合法权益，
行动合法性核对
-/
def check_6692b44af5fb_13 : Rule := ⟨"各级人民政府", .lawful, "依法", "保障少数民族的合法权益"⟩
theorem rule_6692b44af5fb_13 (e : Evidence) :
    review check_6692b44af5fb_13 e = .met ↔ fulfilled check_6692b44af5fb_13 e :=
  met_iff check_6692b44af5fb_13 e
example : tests check_6692b44af5fb_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第十二条（节选）　组织项目验收时，应当合理确定技术、财经、管理方面的专家比例，
办理程度核对
-/
def check_ea0b539ec18d_12 : Rule := ⟨"组织项目验收时，", .quality, "合理", "确定技术、财经、管理方面的专家比例"⟩
theorem rule_ea0b539ec18d_12 (e : Evidence) :
    review check_ea0b539ec18d_12 e = .met ↔ fulfilled check_ea0b539ec18d_12 e :=
  met_iff check_ea0b539ec18d_12 e
example : tests check_ea0b539ec18d_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第二十一条（节选）　破坏、损坏公路路产的单位、个人应当依法予以赔偿；
行动合法性核对
-/
def check_15f3f914075c_21 : Rule := ⟨"破坏、损坏公路路产的单位、个人", .lawful, "依法", "予以赔偿"⟩
theorem rule_15f3f914075c_21 (e : Evidence) :
    review check_15f3f914075c_21 e = .met ↔ fulfilled check_15f3f914075c_21 e :=
  met_iff check_15f3f914075c_21 e
example : tests check_15f3f914075c_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第八条（节选）　妇女联合会应当依法履行反家庭暴力工作职责，
行动合法性核对
-/
def check_a22419e101fd_8 : Rule := ⟨"妇女联合会", .lawful, "依法", "履行反家庭暴力工作职责"⟩
theorem rule_a22419e101fd_8 (e : Evidence) :
    review check_a22419e101fd_8 e = .met ↔ fulfilled check_a22419e101fd_8 e :=
  met_iff check_a22419e101fd_8 e
example : tests check_a22419e101fd_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第五条（节选）　房地产开发必须严格执行城市规划，
办理程度核对
-/
def check_fbe7b8f32a14_5 : Rule := ⟨"房地产开发", .quality, "严格", "执行城市规划"⟩
theorem rule_fbe7b8f32a14_5 (e : Evidence) :
    review check_fbe7b8f32a14_5 e = .met ↔ fulfilled check_fbe7b8f32a14_5 e :=
  met_iff check_fbe7b8f32a14_5 e
example : tests check_fbe7b8f32a14_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第五条（节选）　生产经营单位的从业人员有依法获得安全生产保障的权利，并应当依法履行安全生产方面的义务。
行动合法性核对
-/
def check_4a0c77326696_5 : Rule := ⟨"生产经营单位的从业人员有依法获得安全生产保障的权利，并", .lawful, "依法", "履行安全生产方面的义务"⟩
theorem rule_4a0c77326696_5 (e : Evidence) :
    review check_4a0c77326696_5 e = .met ↔ fulfilled check_4a0c77326696_5 e :=
  met_iff check_4a0c77326696_5 e
example : tests check_4a0c77326696_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第六十二条（节选）　涉及文物保护的相关建设和修缮活动，应当依法履行相关手续。
行动合法性核对
-/
def check_f3c20823b84a_62 : Rule := ⟨"涉及文物保护的相关建设和修缮活动，", .lawful, "依法", "履行相关手续"⟩
theorem rule_f3c20823b84a_62 (e : Evidence) :
    review check_f3c20823b84a_62 e = .met ↔ fulfilled check_f3c20823b84a_62 e :=
  met_iff check_f3c20823b84a_62 e
example : tests check_f3c20823b84a_62 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第二十六条（节选）　城乡建设和发展，应当依法保护和合理利用风景名胜资源，
行动合法性核对
-/
def check_06da40a84176_26 : Rule := ⟨"城乡建设和发展，", .lawful, "依法", "保护和合理利用风景名胜资源"⟩
theorem rule_06da40a84176_26 (e : Evidence) :
    review check_06da40a84176_26 e = .met ↔ fulfilled check_06da40a84176_26 e :=
  met_iff check_06da40a84176_26 e
example : tests check_06da40a84176_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十一条（节选）　在乡规划、村庄规划区内确需占用农用地的，应当依法办理农用地转用审批手续，
行动合法性核对
-/
def check_06da40a84176_41 : Rule := ⟨"在乡规划、村庄规划区内确需占用农用地的，", .lawful, "依法", "办理农用地转用审批手续"⟩
theorem rule_06da40a84176_41 (e : Evidence) :
    review check_06da40a84176_41 e = .met ↔ fulfilled check_06da40a84176_41 e :=
  met_iff check_06da40a84176_41 e
example : tests check_06da40a84176_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十四条（节选）　县级以上地方总工会所属的工人文化宫、职工活动中心等，应当依法纳入当地公共文化服务体系建设，
行动合法性核对
-/
def check_caa763980188_34 : Rule := ⟨"县级以上地方总工会所属的工人文化宫、职工活动中心等，", .lawful, "依法", "纳入当地公共文化服务体系建设"⟩
theorem rule_caa763980188_34 (e : Evidence) :
    review check_caa763980188_34 e = .met ↔ fulfilled check_caa763980188_34 e :=
  met_iff check_caa763980188_34 e
example : tests check_caa763980188_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740ff7b2245b72
原文节选
第十条（节选）　开发利用水资源应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_df3cae04d503_10 : Rule := ⟨"开发利用水资源", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_df3cae04d503_10 (e : Evidence) :
    review check_df3cae04d503_10 e = .met ↔ fulfilled check_df3cae04d503_10 e :=
  met_iff check_df3cae04d503_10 e
example : tests check_df3cae04d503_10 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十五条（节选）　签约双方应当严格履行合同。
办理程度核对
-/
def check_a0f29f0a6fec_15 : Rule := ⟨"签约双方", .quality, "严格", "履行合同"⟩
theorem rule_a0f29f0a6fec_15 (e : Evidence) :
    review check_a0f29f0a6fec_15 e = .met ↔ fulfilled check_a0f29f0a6fec_15 e :=
  met_iff check_a0f29f0a6fec_15 e
example : tests check_a0f29f0a6fec_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十六条（节选）　县级以上红十字会应当依法建立健全信息公开制度，
行动合法性核对
-/
def check_47495c5b81e5_16 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "建立健全信息公开制度"⟩
theorem rule_47495c5b81e5_16 (e : Evidence) :
    review check_47495c5b81e5_16 e = .met ↔ fulfilled check_47495c5b81e5_16 e :=
  met_iff check_47495c5b81e5_16 e
example : tests check_47495c5b81e5_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第三十二条（节选）　建设工程承发包双方应当依法签订书面合同。
行动合法性核对
-/
def check_37664d9b87a1_32 : Rule := ⟨"建设工程承发包双方", .lawful, "依法", "签订书面合同"⟩
theorem rule_37664d9b87a1_32 (e : Evidence) :
    review check_37664d9b87a1_32 e = .met ↔ fulfilled check_37664d9b87a1_32 e :=
  met_iff check_37664d9b87a1_32 e
example : tests check_37664d9b87a1_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十八条（节选）　学校、幼儿园应当按照有关规定设立卫生室（保健室），
行动与明示依据核对
-/
def check_d6fcc620bbf9_18 : Rule := ⟨"学校、幼儿园", .reference, "按照有关规定", "设立卫生室（保健室）"⟩
theorem rule_d6fcc620bbf9_18 (e : Evidence) :
    review check_d6fcc620bbf9_18 e = .met ↔ fulfilled check_d6fcc620bbf9_18 e :=
  met_iff check_d6fcc620bbf9_18 e
example : tests check_d6fcc620bbf9_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十条（节选）　涉及枸杞产业的市、县级人民政府应当严格执行耕地保护政策，
办理程度核对
-/
def check_bc22e5c01edd_10 : Rule := ⟨"涉及枸杞产业的市、县级人民政府", .quality, "严格", "执行耕地保护政策"⟩
theorem rule_bc22e5c01edd_10 (e : Evidence) :
    review check_bc22e5c01edd_10 e = .met ↔ fulfilled check_bc22e5c01edd_10 e :=
  met_iff check_bc22e5c01edd_10 e
example : tests check_bc22e5c01edd_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十一条（节选）　涉及枸杞产业的市、县级人民政府应当严格落实水资源刚性约束制度，
办理程度核对
-/
def check_bc22e5c01edd_11 : Rule := ⟨"涉及枸杞产业的市、县级人民政府", .quality, "严格", "落实水资源刚性约束制度"⟩
theorem rule_bc22e5c01edd_11 (e : Evidence) :
    review check_bc22e5c01edd_11 e = .met ↔ fulfilled check_bc22e5c01edd_11 e :=
  met_iff check_bc22e5c01edd_11 e
example : tests check_bc22e5c01edd_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第十三条（节选）　枸杞产区的市、县级人民政府应当按照集中连片、规模适度、优质高效、标准规范的发展方式，
行动与明示依据核对
-/
def check_bc22e5c01edd_13 : Rule := ⟨"枸杞产区的市、县级人民政府", .reference, "按照集中连片、规模适度、优质高效、标准", "规范的发展方式"⟩
theorem rule_bc22e5c01edd_13 (e : Evidence) :
    review check_bc22e5c01edd_13 e = .met ↔ fulfilled check_bc22e5c01edd_13 e :=
  met_iff check_bc22e5c01edd_13 e
example : tests check_bc22e5c01edd_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第二十条（节选）　省人民政府和枸杞产区的市、县级人民政府林草主管部门应当严格保护野生枸杞天然林资源，
办理程度核对
-/
def check_bc22e5c01edd_20 : Rule := ⟨"省人民政府和枸杞产区的市、县级人民政府林草主管部门", .quality, "严格", "保护野生枸杞天然林资源"⟩
theorem rule_bc22e5c01edd_20 (e : Evidence) :
    review check_bc22e5c01edd_20 e = .met ↔ fulfilled check_bc22e5c01edd_20 e :=
  met_iff check_bc22e5c01edd_20 e
example : tests check_bc22e5c01edd_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十条（节选）　乡（民族乡、镇）人民政府和城市街道办事处辖区内适合残疾人就业的公益性岗位，应当优先安排残疾人。
行动优先性核对
-/
def check_73df013f4bfe_30 : Rule := ⟨"乡（民族乡、镇）人民政府和城市街道办事处辖区内适合残疾人就业的公益性岗位，", .priority, "优先", "安排残疾人"⟩
theorem rule_73df013f4bfe_30 (e : Evidence) :
    review check_73df013f4bfe_30 e = .met ↔ fulfilled check_73df013f4bfe_30 e :=
  met_iff check_73df013f4bfe_30 e
example : tests check_73df013f4bfe_30 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第十三条（节选）　水利工程建设项目应当依法实行项目法人责任制、招标投标制、工程监理制、合同管理制。
行动合法性核对
-/
def check_a5ccae2ed23d_13 : Rule := ⟨"水利工程建设项目", .lawful, "依法", "实行项目法人责任制、招标投标制、工程监理制、合同管理制"⟩
theorem rule_a5ccae2ed23d_13 (e : Evidence) :
    review check_a5ccae2ed23d_13 e = .met ↔ fulfilled check_a5ccae2ed23d_13 e :=
  met_iff check_a5ccae2ed23d_13 e
example : tests check_a5ccae2ed23d_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十四条（节选）　专职消防队应当按照国家标准建设消防站，
行动与明示依据核对
-/
def check_355d2b53d59e_44 : Rule := ⟨"专职消防队", .reference, "按照国家标准", "建设消防站"⟩
theorem rule_355d2b53d59e_44 (e : Evidence) :
    review check_355d2b53d59e_44 e = .met ↔ fulfilled check_355d2b53d59e_44 e :=
  met_iff check_355d2b53d59e_44 e
example : tests check_355d2b53d59e_44 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第四条（节选）　发展清洁能源产业应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求，
办理程度核对
-/
def check_949359fca10f_4 : Rule := ⟨"发展清洁能源产业", .quality, "严格", "落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求"⟩
theorem rule_949359fca10f_4 (e : Evidence) :
    review check_949359fca10f_4 e = .met ↔ fulfilled check_949359fca10f_4 e :=
  met_iff check_949359fca10f_4 e
example : tests check_949359fca10f_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c19d8a67b4
原文节选
第三十四条（节选）　采矿权人应当按照规定编制矿山地质环境保护与土地复垦方案，
行动与明示依据核对
-/
def check_d11045ed66cf_34 : Rule := ⟨"采矿权人", .reference, "按照规定", "编制矿山地质环境保护与土地复垦方案"⟩
theorem rule_d11045ed66cf_34 (e : Evidence) :
    review check_d11045ed66cf_34 e = .met ↔ fulfilled check_d11045ed66cf_34 e :=
  met_iff check_d11045ed66cf_34 e
example : tests check_d11045ed66cf_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第九条（节选）　勘查、开采矿产资源，应当依法缴纳矿业权使用费、资源税、资源补偿费。
行动合法性核对
-/
def check_06a1ef19c08b_9 : Rule := ⟨"勘查、开采矿产资源，", .lawful, "依法", "缴纳矿业权使用费、资源税、资源补偿费"⟩
theorem rule_06a1ef19c08b_9 (e : Evidence) :
    review check_06a1ef19c08b_9 e = .met ↔ fulfilled check_06a1ef19c08b_9 e :=
  met_iff check_06a1ef19c08b_9 e
example : tests check_06a1ef19c08b_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第五十条（节选）　勘查、开采矿产资源应当依法办理用地手续，
行动合法性核对
-/
def check_06a1ef19c08b_50 : Rule := ⟨"勘查、开采矿产资源", .lawful, "依法", "办理用地手续"⟩
theorem rule_06a1ef19c08b_50 (e : Evidence) :
    review check_06a1ef19c08b_50 e = .met ↔ fulfilled check_06a1ef19c08b_50 e :=
  met_iff check_06a1ef19c08b_50 e
example : tests check_06a1ef19c08b_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二十三条（节选）　退耕还林还草应当充分尊重农牧民的意愿，
办理程度核对
-/
def check_485e4db4bdc5_23 : Rule := ⟨"退耕还林还草", .quality, "充分", "尊重农牧民的意愿"⟩
theorem rule_485e4db4bdc5_23 (e : Evidence) :
    review check_485e4db4bdc5_23 e = .met ↔ fulfilled check_485e4db4bdc5_23 e :=
  met_iff check_485e4db4bdc5_23 e
example : tests check_485e4db4bdc5_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十五条（节选）　执法机关及其工作人员违法进行罚没处罚，给自然人、法人和非法人组织的合法权益造成损害的，应当按《中华人民共和国国家赔偿法》的规定予以赔偿。
行动与明示依据核对
-/
def check_0ae117306670_25 : Rule := ⟨"执法机关及其工作人员违法进行罚没处罚，给自然人、法人和非法人组织的合法权益造成损害的，", .reference, "按《中华人民共和国国家赔偿法》的规定", "予以赔偿"⟩
theorem rule_0ae117306670_25 (e : Evidence) :
    review check_0ae117306670_25 e = .met ↔ fulfilled check_0ae117306670_25 e :=
  met_iff check_0ae117306670_25 e
example : tests check_0ae117306670_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第十八条（节选）　市、县级人民政府应当合理确定城镇社区规模，
办理程度核对
-/
def check_c25e3eea7ada_18 : Rule := ⟨"市、县级人民政府", .quality, "合理", "确定城镇社区规模"⟩
theorem rule_c25e3eea7ada_18 (e : Evidence) :
    review check_c25e3eea7ada_18 e = .met ↔ fulfilled check_c25e3eea7ada_18 e :=
  met_iff check_c25e3eea7ada_18 e
example : tests check_c25e3eea7ada_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十四条（节选）　城镇开发边界内的新建建筑，应当按照绿色建筑标准进行规划、设计和建设，
行动与明示依据核对
-/
def check_c25e3eea7ada_24 : Rule := ⟨"城镇开发边界内的新建建筑，", .reference, "按照绿色建筑标准", "进行规划、设计和建设"⟩
theorem rule_c25e3eea7ada_24 (e : Evidence) :
    review check_c25e3eea7ada_24 e = .met ↔ fulfilled check_c25e3eea7ada_24 e :=
  met_iff check_c25e3eea7ada_24 e
example : tests check_c25e3eea7ada_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第二十五条（节选）　市、县级人民政府实施城市更新应当依法保护历史文化遗产，
行动合法性核对
-/
def check_c25e3eea7ada_25 : Rule := ⟨"市、县级人民政府实施城市更新", .lawful, "依法", "保护历史文化遗产"⟩
theorem rule_c25e3eea7ada_25 (e : Evidence) :
    review check_c25e3eea7ada_25 e = .met ↔ fulfilled check_c25e3eea7ada_25 e :=
  met_iff check_c25e3eea7ada_25 e
example : tests check_c25e3eea7ada_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
