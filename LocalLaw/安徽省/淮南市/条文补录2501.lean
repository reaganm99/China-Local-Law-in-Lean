import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第六条（节选）　学校应当依法履行对学生进行安全教育、管理和保护的职责。
行动合法性核对
-/
def check_328fb01f80c8_6 : Rule := ⟨"学校", .lawful, "依法", "履行对学生进行安全教育、管理和保护的职责"⟩
theorem rule_328fb01f80c8_6 (e : Evidence) :
    review check_328fb01f80c8_6 e = .met ↔ fulfilled check_328fb01f80c8_6 e :=
  met_iff check_328fb01f80c8_6 e
example : tests check_328fb01f80c8_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第七条（节选）　制定立法计划应当按照法规的性质、内容和有关部门的工作职责确定法规的起草单位。
行动与明示依据核对
-/
def check_d12bfe2853d5_7 : Rule := ⟨"制定立法计划", .reference, "按照法规的性质、内容和有关部门的工作职责", "确定法规的起草单位"⟩
theorem rule_d12bfe2853d5_7 (e : Evidence) :
    review check_d12bfe2853d5_7 e = .met ↔ fulfilled check_d12bfe2853d5_7 e :=
  met_iff check_d12bfe2853d5_7 e
example : tests check_d12bfe2853d5_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第八条（节选）　在法规起草过程中，市人民代表大会有关专门委员会和常务委员会有关工作机构应当提前参与有关问题的讨论、论证，
行动时效性核对
-/
def check_d12bfe2853d5_8 : Rule := ⟨"在法规起草过程中，市人民代表大会有关专门委员会和常务委员会有关工作机构", .timing, "提前", "参与有关问题的讨论、论证"⟩
theorem rule_d12bfe2853d5_8 (e : Evidence) :
    review check_d12bfe2853d5_8 e = .met ↔ fulfilled check_d12bfe2853d5_8 e :=
  met_iff check_d12bfe2853d5_8 e
example : tests check_d12bfe2853d5_8 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十八条（节选）　供水企业应当按照依法核定的标准收取费用。
行动与明示依据核对
-/
def check_62594e7cd1ca_18 : Rule := ⟨"供水企业", .reference, "按照依法核定的标准", "收取费用"⟩
theorem rule_62594e7cd1ca_18 (e : Evidence) :
    review check_62594e7cd1ca_18 e = .met ↔ fulfilled check_62594e7cd1ca_18 e :=
  met_iff check_62594e7cd1ca_18 e
example : tests check_62594e7cd1ca_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第四条（节选）　市人民政府应当优先解决城市低收入家庭住房困难，
行动优先性核对
-/
def check_9e2aeb89dcff_4 : Rule := ⟨"市人民政府", .priority, "优先", "解决城市低收入家庭住房困难"⟩
theorem rule_9e2aeb89dcff_4 (e : Evidence) :
    review check_9e2aeb89dcff_4 e = .met ↔ fulfilled check_9e2aeb89dcff_4 e :=
  met_iff check_9e2aeb89dcff_4 e
example : tests check_9e2aeb89dcff_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第二十条（节选）　城市主要道路两侧的建筑物，应当按照要求选用绿篱、花坛（花池）、草坪等作为分界。
行动与明示依据核对
-/
def check_8c9f6a70c9f2_20 : Rule := ⟨"城市主要道路两侧的建筑物，", .reference, "按照要求", "选用绿篱、花坛（花池）、草坪等作为分界"⟩
theorem rule_8c9f6a70c9f2_20 (e : Evidence) :
    review check_8c9f6a70c9f2_20 e = .met ↔ fulfilled check_8c9f6a70c9f2_20 e :=
  met_iff check_8c9f6a70c9f2_20 e
example : tests check_8c9f6a70c9f2_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第五条（节选）　自然资源和规划、林业、生态环境、住房和城乡建设、交通运输、水利等有关部门，应当按照各自职责做好城市绿化相关工作。
行动与明示依据核对
-/
def check_108a9d5d5014_5 : Rule := ⟨"自然资源和规划、林业、生态环境、住房和城乡建设、交通运输、水利等有关部门，", .reference, "按照各自职责", "做好城市绿化相关工作"⟩
theorem rule_108a9d5d5014_5 (e : Evidence) :
    review check_108a9d5d5014_5 e = .met ↔ fulfilled check_108a9d5d5014_5 e :=
  met_iff check_108a9d5d5014_5 e
example : tests check_108a9d5d5014_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第二十一条（节选）　学前教育机构应当严格执行收费标准，
办理程度核对
-/
def check_ce006ee71984_21 : Rule := ⟨"学前教育机构", .quality, "严格", "执行收费标准"⟩
theorem rule_ce006ee71984_21 (e : Evidence) :
    review check_ce006ee71984_21 e = .met ↔ fulfilled check_ce006ee71984_21 e :=
  met_iff check_ce006ee71984_21 e
example : tests check_ce006ee71984_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十五条（节选）　占用单位和个人应当按照要求恢复城市道路原状。
行动与明示依据核对
-/
def check_060a05c4725d_25 : Rule := ⟨"占用单位和个人", .reference, "按照要求", "恢复城市道路原状"⟩
theorem rule_060a05c4725d_25 (e : Evidence) :
    review check_060a05c4725d_25 e = .met ↔ fulfilled check_060a05c4725d_25 e :=
  met_iff check_060a05c4725d_25 e
example : tests check_060a05c4725d_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第七条（节选）　建设水工程及在河道、湖泊、水工程管理范围内建设其他建设项目，应当依法办理审批手续。
行动合法性核对
-/
def check_7faa80535d7c_7 : Rule := ⟨"建设水工程及在河道、湖泊、水工程管理范围内建设其他建设项目，", .lawful, "依法", "办理审批手续"⟩
theorem rule_7faa80535d7c_7 (e : Evidence) :
    review check_7faa80535d7c_7 e = .met ↔ fulfilled check_7faa80535d7c_7 e :=
  met_iff check_7faa80535d7c_7 e
example : tests check_7faa80535d7c_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十条（节选）　农业农村、市场监督管理、商务、城市管理、卫生健康等有关部门应当按照职责加强对淮南牛肉汤原材料种植养殖、加工包装、专业市场、餐饮门店等全产业链食品安全的监督管理。
行动与明示依据核对
-/
def check_ee3e9f77467a_20 : Rule := ⟨"农业农村、市场监督管理、商务、城市管理、卫生健康等有关部门", .reference, "按照职责", "加强对淮南牛肉汤原材料种植养殖、加工包装、专业市场、餐饮门店等全产业链食品安全的监督管理"⟩
theorem rule_ee3e9f77467a_20 (e : Evidence) :
    review check_ee3e9f77467a_20 e = .met ↔ fulfilled check_ee3e9f77467a_20 e :=
  met_iff check_ee3e9f77467a_20 e
example : tests check_ee3e9f77467a_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第二十三条（节选）　市和县、区人民政府及其有关部门应当合理配置公共资源，
办理程度核对
-/
def check_ee3e9f77467a_23 : Rule := ⟨"市和县、区人民政府及其有关部门", .quality, "合理", "配置公共资源"⟩
theorem rule_ee3e9f77467a_23 (e : Evidence) :
    review check_ee3e9f77467a_23 e = .met ↔ fulfilled check_ee3e9f77467a_23 e :=
  met_iff check_ee3e9f77467a_23 e
example : tests check_ee3e9f77467a_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十二条（节选）　市和县、区人民政府及其有关部门应当依法保障淮南牛肉汤产业相关项目的用地供给，
行动合法性核对
-/
def check_ee3e9f77467a_32 : Rule := ⟨"市和县、区人民政府及其有关部门", .lawful, "依法", "保障淮南牛肉汤产业相关项目的用地供给"⟩
theorem rule_ee3e9f77467a_32 (e : Evidence) :
    review check_ee3e9f77467a_32 e = .met ↔ fulfilled check_ee3e9f77467a_32 e :=
  met_iff check_ee3e9f77467a_32 e
example : tests check_ee3e9f77467a_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第十四条（节选）　市和县、区人民政府应当积极支持中小企业开展科技创新活动，
办理程度核对
-/
def check_f6f7d46389e4_14 : Rule := ⟨"市和县、区人民政府", .quality, "积极", "支持中小企业开展科技创新活动"⟩
theorem rule_f6f7d46389e4_14 (e : Evidence) :
    review check_f6f7d46389e4_14 e = .met ↔ fulfilled check_f6f7d46389e4_14 e :=
  met_iff check_f6f7d46389e4_14 e
example : tests check_f6f7d46389e4_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
