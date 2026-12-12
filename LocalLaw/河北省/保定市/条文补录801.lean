import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《保定市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f3b7ef83472
原文节选
第四条（节选）　市、县级教育行政部门负责中小学校、幼儿园规划建设的组织实施工作。
直接负责事项
-/
def check_8fee1b776d0f_4 : Rule := ⟨.direct, "市、县级教育行政部门", "中小学校、幼儿园规划建设的组织实施工作"⟩
theorem rule_8fee1b776d0f_4 (x : Record) :
    assess check_8fee1b776d0f_4 x = .missing ↔
      x.inScope check_8fee1b776d0f_4.office check_8fee1b776d0f_4.matter = .yes ∧
      allocation check_8fee1b776d0f_4 x = .yes ∧ x.performed check_8fee1b776d0f_4.office check_8fee1b776d0f_4.matter = .no :=
  missing_iff _ _
example : tests check_8fee1b776d0f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市促进先进制造业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca5311c426c3c
原文节选
第四条（节选）　市、县级人民政府工业和信息化主管部门负责先进制造业协调推进、指导评价等工作。
直接负责事项
-/
def check_d4e44bd3c51c_4 : Rule := ⟨.direct, "市、县级人民政府工业和信息化主管部门", "先进制造业协调推进、指导评价等工作"⟩
theorem rule_d4e44bd3c51c_4 (x : Record) :
    assess check_d4e44bd3c51c_4 x = .missing ↔
      x.inScope check_d4e44bd3c51c_4.office check_d4e44bd3c51c_4.matter = .yes ∧
      allocation check_d4e44bd3c51c_4 x = .yes ∧ x.performed check_d4e44bd3c51c_4.office check_d4e44bd3c51c_4.matter = .no :=
  missing_iff _ _
example : tests check_d4e44bd3c51c_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ed013913f47e4
原文节选
第六条（节选）　市、县级人民政府体育行政部门负责本行政区域内的全民健身工作。
直接负责事项
-/
def check_1191758c33a3_6 : Rule := ⟨.direct, "市、县级人民政府体育行政部门", "本行政区域内的全民健身工作"⟩
theorem rule_1191758c33a3_6 (x : Record) :
    assess check_1191758c33a3_6 x = .missing ↔
      x.inScope check_1191758c33a3_6.office check_1191758c33a3_6.matter = .yes ∧
      allocation check_1191758c33a3_6 x = .yes ∧ x.performed check_1191758c33a3_6.office check_1191758c33a3_6.matter = .no :=
  missing_iff _ _
example : tests check_1191758c33a3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45bb7ae80965
原文节选
第四条（节选）　市人民政府负责历史文化名城的保护利用和监督管理工作。
直接负责事项
-/
def check_58cdca8ade8f_4 : Rule := ⟨.direct, "市人民政府", "历史文化名城的保护利用和监督管理工作"⟩
theorem rule_58cdca8ade8f_4 (x : Record) :
    assess check_58cdca8ade8f_4 x = .missing ↔
      x.inScope check_58cdca8ade8f_4.office check_58cdca8ade8f_4.matter = .yes ∧
      allocation check_58cdca8ade8f_4 x = .yes ∧ x.performed check_58cdca8ade8f_4.office check_58cdca8ade8f_4.matter = .no :=
  missing_iff _ _
example : tests check_58cdca8ade8f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第五条（节选）　县(市、区)园林绿化主管部门负责本行政区域内的城市园林绿化工作。
直接负责事项
-/
def check_c0c1300d0bb2_5 : Rule := ⟨.direct, "县(市、区)园林绿化主管部门", "本行政区域内的城市园林绿化工作"⟩
theorem rule_c0c1300d0bb2_5 (x : Record) :
    assess check_c0c1300d0bb2_5 x = .missing ↔
      x.inScope check_c0c1300d0bb2_5.office check_c0c1300d0bb2_5.matter = .yes ∧
      allocation check_c0c1300d0bb2_5 x = .yes ∧ x.performed check_c0c1300d0bb2_5.office check_c0c1300d0bb2_5.matter = .no :=
  missing_iff _ _
example : tests check_c0c1300d0bb2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第四条（节选）　市人民政府市容和环境卫生行政主管部门负责全市城市市容和环境卫生管理工作。
直接负责事项
-/
def check_85481e54e05b_4 : Rule := ⟨.direct, "市人民政府市容和环境卫生行政主管部门", "全市城市市容和环境卫生管理工作"⟩
theorem rule_85481e54e05b_4 (x : Record) :
    assess check_85481e54e05b_4 x = .missing ↔
      x.inScope check_85481e54e05b_4.office check_85481e54e05b_4.matter = .yes ∧
      allocation check_85481e54e05b_4 x = .yes ∧ x.performed check_85481e54e05b_4.office check_85481e54e05b_4.matter = .no :=
  missing_iff _ _
example : tests check_85481e54e05b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第五条（节选）　县级人民政府确立的城市更新主管部门负责本行政区域内的城市更新工作。
直接负责事项
-/
def check_37a0abc9ece6_5 : Rule := ⟨.direct, "县级人民政府确立的城市更新主管部门", "本行政区域内的城市更新工作"⟩
theorem rule_37a0abc9ece6_5 (x : Record) :
    assess check_37a0abc9ece6_5 x = .missing ↔
      x.inScope check_37a0abc9ece6_5.office check_37a0abc9ece6_5.matter = .yes ∧
      allocation check_37a0abc9ece6_5 x = .yes ∧ x.performed check_37a0abc9ece6_5.office check_37a0abc9ece6_5.matter = .no :=
  missing_iff _ _
example : tests check_37a0abc9ece6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市定窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae561e120b42
原文节选
第六条（节选）　市和相关县级人民政府文化和旅游主管部门负责本行政区域内的定窑文化保护传承利用工作。
直接负责事项
-/
def check_269d24d62c1c_6 : Rule := ⟨.direct, "市和相关县级人民政府文化和旅游主管部门", "本行政区域内的定窑文化保护传承利用工作"⟩
theorem rule_269d24d62c1c_6 (x : Record) :
    assess check_269d24d62c1c_6 x = .missing ↔
      x.inScope check_269d24d62c1c_6.office check_269d24d62c1c_6.matter = .yes ∧
      allocation check_269d24d62c1c_6 x = .yes ∧ x.performed check_269d24d62c1c_6.office check_269d24d62c1c_6.matter = .no :=
  missing_iff _ _
example : tests check_269d24d62c1c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第六条（节选）　市、县级人民政府负责本行政区域内的工业遗产保护与利用工作。
直接负责事项
-/
def check_0f896e9abd33_6 : Rule := ⟨.direct, "市、县级人民政府", "本行政区域内的工业遗产保护与利用工作"⟩
theorem rule_0f896e9abd33_6 (x : Record) :
    assess check_0f896e9abd33_6 x = .missing ↔
      x.inScope check_0f896e9abd33_6.office check_0f896e9abd33_6.matter = .yes ∧
      allocation check_0f896e9abd33_6 x = .yes ∧ x.performed check_0f896e9abd33_6.office check_0f896e9abd33_6.matter = .no :=
  missing_iff _ _
example : tests check_0f896e9abd33_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第三条（节选）　市邮政管理部门负责本市行政区域内快递业的发展促进和监督管理工作。
直接负责事项
-/
def check_21a3c99fbc5d_3 : Rule := ⟨.direct, "市邮政管理部门", "本市行政区域内快递业的发展促进和监督管理工作"⟩
theorem rule_21a3c99fbc5d_3 (x : Record) :
    assess check_21a3c99fbc5d_3 x = .missing ↔
      x.inScope check_21a3c99fbc5d_3.office check_21a3c99fbc5d_3.matter = .yes ∧
      allocation check_21a3c99fbc5d_3 x = .yes ∧ x.performed check_21a3c99fbc5d_3.office check_21a3c99fbc5d_3.matter = .no :=
  missing_iff _ _
example : tests check_21a3c99fbc5d_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第四条（节选）　市、县级精神文明建设委员会负责统筹推进本行政区域内的文明行为促进工作。
直接负责事项
-/
def check_2d968b67fcb9_4 : Rule := ⟨.direct, "市、县级精神文明建设委员会", "统筹推进本行政区域内的文明行为促进工作"⟩
theorem rule_2d968b67fcb9_4 (x : Record) :
    assess check_2d968b67fcb9_4 x = .missing ↔
      x.inScope check_2d968b67fcb9_4.office check_2d968b67fcb9_4.matter = .yes ∧
      allocation check_2d968b67fcb9_4 x = .yes ∧ x.performed check_2d968b67fcb9_4.office check_2d968b67fcb9_4.matter = .no :=
  missing_iff _ _
example : tests check_2d968b67fcb9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第五条（节选）　市、县级人民政府工作部门应当按照各自职责，做好文明行为促进工作。
职责分工事项
-/
def check_2d968b67fcb9_5 : Rule := ⟨.allocated, "市、县级人民政府工作部门", "做好文明行为促进工作"⟩
theorem rule_2d968b67fcb9_5 (x : Record) :
    assess check_2d968b67fcb9_5 x = .missing ↔
      x.inScope check_2d968b67fcb9_5.office check_2d968b67fcb9_5.matter = .yes ∧
      allocation check_2d968b67fcb9_5 x = .yes ∧ x.performed check_2d968b67fcb9_5.office check_2d968b67fcb9_5.matter = .no :=
  missing_iff _ _
example : tests check_2d968b67fcb9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第二十四条（节选）　市、县级人民政府及其有关部门负责推动入淀湿地净化系统建设。
直接负责事项
-/
def check_78435a9a53f3_24 : Rule := ⟨.direct, "市、县级人民政府及其有关部门", "推动入淀湿地净化系统建设"⟩
theorem rule_78435a9a53f3_24 (x : Record) :
    assess check_78435a9a53f3_24 x = .missing ↔
      x.inScope check_78435a9a53f3_24.office check_78435a9a53f3_24.matter = .yes ∧
      allocation check_78435a9a53f3_24 x = .yes ∧ x.performed check_78435a9a53f3_24.office check_78435a9a53f3_24.matter = .no :=
  missing_iff _ _
example : tests check_78435a9a53f3_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十二条（节选）　市、县级人民政府负责矿山环境综合治理工作。
直接负责事项
-/
def check_78435a9a53f3_32 : Rule := ⟨.direct, "市、县级人民政府", "矿山环境综合治理工作"⟩
theorem rule_78435a9a53f3_32 (x : Record) :
    assess check_78435a9a53f3_32 x = .missing ↔
      x.inScope check_78435a9a53f3_32.office check_78435a9a53f3_32.matter = .yes ∧
      allocation check_78435a9a53f3_32 x = .yes ∧ x.performed check_78435a9a53f3_32.office check_78435a9a53f3_32.matter = .no :=
  missing_iff _ _
example : tests check_78435a9a53f3_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市白石山景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
原文节选
第五条（节选）　涞源白石山管理机构负责统筹白石山景区的保护和管理工作。
直接负责事项
-/
def check_0fd1376cb0b7_5 : Rule := ⟨.direct, "涞源白石山管理机构", "统筹白石山景区的保护和管理工作"⟩
theorem rule_0fd1376cb0b7_5 (x : Record) :
    assess check_0fd1376cb0b7_5 x = .missing ↔
      x.inScope check_0fd1376cb0b7_5.office check_0fd1376cb0b7_5.matter = .yes ∧
      allocation check_0fd1376cb0b7_5 x = .yes ∧ x.performed check_0fd1376cb0b7_5.office check_0fd1376cb0b7_5.matter = .no :=
  missing_iff _ _
example : tests check_0fd1376cb0b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172920741060ada
原文节选
第四条（节选）　市、县级人民政府自然资源主管部门负责禁牧管理和实施工作；
直接负责事项
-/
def check_c6b513582776_4 : Rule := ⟨.direct, "市、县级人民政府自然资源主管部门", "禁牧管理和实施工作"⟩
theorem rule_c6b513582776_4 (x : Record) :
    assess check_c6b513582776_4 x = .missing ↔
      x.inScope check_c6b513582776_4.office check_c6b513582776_4.matter = .yes ∧
      allocation check_c6b513582776_4 x = .yes ∧ x.performed check_c6b513582776_4.office check_c6b513582776_4.matter = .no :=
  missing_iff _ _
example : tests check_c6b513582776_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保定市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117cee767d5e
原文节选
第五条（节选）　教育行政部门、人力资源和社会保障部门负责推动职业教育面向产业需求培养人才、提供服务、促进发展。
直接负责事项
-/
def check_47a37fefe171_5 : Rule := ⟨.direct, "教育行政部门、人力资源和社会保障部门", "推动职业教育面向产业需求培养人才、提供服务、促进发展"⟩
theorem rule_47a37fefe171_5 (x : Record) :
    assess check_47a37fefe171_5 x = .missing ↔
      x.inScope check_47a37fefe171_5.office check_47a37fefe171_5.matter = .yes ∧
      allocation check_47a37fefe171_5 x = .yes ∧ x.performed check_47a37fefe171_5.office check_47a37fefe171_5.matter = .no :=
  missing_iff _ _
example : tests check_47a37fefe171_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
