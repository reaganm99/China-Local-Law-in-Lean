import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第四十七条（节选）　台湾居民可以直接在本省出入境口岸申领一次有效《台湾居民来往大陆通行证》或者一次有效入境签注。
主体许可行为
-/
def check_9227e2f3ffe9_47 : Rule := ⟨.may, none, some "台湾居民", "直接在本省出入境口岸申领一次有效《台湾居民来往大陆通行证》或者一次有效入境签注"⟩
theorem rule_9227e2f3ffe9_47 (x : Request) :
    basis check_9227e2f3ffe9_47 x = .allowed ↔ established check_9227e2f3ffe9_47 x :=
  basis_iff check_9227e2f3ffe9_47 x
example : tests check_9227e2f3ffe9_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二十二条（节选）　提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。
条件许可行为
-/
def check_3763467d367c_22 : Rule := ⟨.may, some "提出质询案的代表半数以上对答复不满意的", none, "要求受质询机关再作答复"⟩
theorem rule_3763467d367c_22 (x : Request) :
    basis check_3763467d367c_22 x = .allowed ↔ established check_3763467d367c_22 x :=
  basis_iff check_3763467d367c_22 x
example : tests check_3763467d367c_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十五条（节选）　代表不足三人的，可以联合组成代表小组。
条件许可行为
-/
def check_3763467d367c_45 : Rule := ⟨.may, some "代表不足三人的", none, "联合组成代表小组"⟩
theorem rule_3763467d367c_45 (x : Request) :
    basis check_3763467d367c_45 x = .allowed ↔ established check_3763467d367c_45 x :=
  basis_iff check_3763467d367c_45 x
example : tests check_3763467d367c_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第四十七条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_3763467d367c_47 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_3763467d367c_47 (x : Request) :
    basis check_3763467d367c_47 x = .allowed ↔ established check_3763467d367c_47 x :=
  basis_iff check_3763467d367c_47 x
example : tests check_3763467d367c_47 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第五十二条（节选）　县级以上人民代表大会常务委员会组织代表履职学习时，可以邀请本行政区域内的乡镇人民代表大会代表参加。
条件许可行为
-/
def check_3763467d367c_52 : Rule := ⟨.may, some "县级以上人民代表大会常务委员会组织代表履职学习时", none, "邀请本行政区域内的乡镇人民代表大会代表参加"⟩
theorem rule_3763467d367c_52 (x : Request) :
    basis check_3763467d367c_52 x = .allowed ↔ established check_3763467d367c_52 x :=
  basis_iff check_3763467d367c_52 x
example : tests check_3763467d367c_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第三十一条（节选）　当事人对行政强制措施或者行政处罚不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_817c99c75cae_31 : Rule := ⟨.may, some "当事人对行政强制措施或者行政处罚不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_817c99c75cae_31 (x : Request) :
    basis check_817c99c75cae_31 x = .allowed ↔ established check_817c99c75cae_31 x :=
  basis_iff check_817c99c75cae_31 x
example : tests check_817c99c75cae_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十条（节选）　代表可以书面形式要求撤回建议、批评和意见。
主体许可行为
-/
def check_a51730f02f87_10 : Rule := ⟨.may, none, some "代表", "书面形式要求撤回建议、批评和意见"⟩
theorem rule_a51730f02f87_10 (x : Request) :
    basis check_a51730f02f87_10 x = .allowed ↔ established check_a51730f02f87_10 x :=
  basis_iff check_a51730f02f87_10 x
example : tests check_a51730f02f87_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第二十六条（节选）　代表可以就建议、批评和意见办理情况向省人大常委会代表工作机构提出约见承办单位负责人。
主体许可行为
-/
def check_a51730f02f87_26 : Rule := ⟨.may, none, some "代表", "就建议、批评和意见办理情况向省人大常委会代表工作机构提出约见承办单位负责人"⟩
theorem rule_a51730f02f87_26 (x : Request) :
    basis check_a51730f02f87_26 x = .allowed ↔ established check_a51730f02f87_26 x :=
  basis_iff check_a51730f02f87_26 x
example : tests check_a51730f02f87_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十一条（节选）　提出质询案的代表团或者代表过半数对受质询机关答复不满意的，可以要求其再作答复。
条件许可行为
-/
def check_f3291d371061_11 : Rule := ⟨.may, some "提出质询案的代表团或者代表过半数对受质询机关答复不满意的", none, "要求其再作答复"⟩
theorem rule_f3291d371061_11 (x : Request) :
    basis check_f3291d371061_11 x = .allowed ↔ established check_f3291d371061_11 x :=
  basis_iff check_f3291d371061_11 x
example : tests check_f3291d371061_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会及其常务委员会处理质询案规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee68652e2b
原文节选
第十二条（节选）　提出质询案的常委会组成人员过半数对受质询机关的答复不满意的，可以要求其再作答复。
条件许可行为
-/
def check_f3291d371061_12 : Rule := ⟨.may, some "提出质询案的常委会组成人员过半数对受质询机关的答复不满意的", none, "要求其再作答复"⟩
theorem rule_f3291d371061_12 (x : Request) :
    basis check_f3291d371061_12 x = .allowed ↔ established check_f3291d371061_12 x :=
  basis_iff check_f3291d371061_12 x
example : tests check_f3291d371061_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第十一条（节选）　省人大常委会人事任免工作机构在审核过程中，可以向有关单位了解情况。
条件许可行为
-/
def check_172da9795a45_11 : Rule := ⟨.may, some "省人大常委会人事任免工作机构在审核过程中", none, "向有关单位了解情况"⟩
theorem rule_172da9795a45_11 (x : Request) :
    basis check_172da9795a45_11 x = .allowed ↔ established check_172da9795a45_11 x :=
  basis_iff check_172da9795a45_11 x
example : tests check_172da9795a45_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二十二条（节选）　在省人民代表大会闭会期间，省人大常委会可以决定撤销个别副省长的职务；
条件许可行为
-/
def check_172da9795a45_22 : Rule := ⟨.may, some "在省人民代表大会闭会期间", some "省人大常委会", "决定撤销个别副省长的职务"⟩
theorem rule_172da9795a45_22 (x : Request) :
    basis check_172da9795a45_22 x = .allowed ↔ established check_172da9795a45_22 x :=
  basis_iff check_172da9795a45_22 x
example : tests check_172da9795a45_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第八条（节选）　省人大代表可以持代表证就地进行视察。
主体许可行为
-/
def check_fcd7e591397f_8 : Rule := ⟨.may, none, some "省人大代表", "持代表证就地进行视察"⟩
theorem rule_fcd7e591397f_8 (x : Request) :
    basis check_fcd7e591397f_8 x = .allowed ↔ established check_fcd7e591397f_8 x :=
  basis_iff check_fcd7e591397f_8 x
example : tests check_fcd7e591397f_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十四条（节选）　省人大常委会组成人员在参加执法检查、视察或者专题调研、立法调研、专题视察等活动时，可以走访省人大代表、邀请省人大代表座谈或者参加活动。
条件许可行为
-/
def check_fcd7e591397f_14 : Rule := ⟨.may, some "省人大常委会组成人员在参加执法检查、视察或者专题调研、立法调研、专题视察等活动时", none, "走访省人大代表、邀请省人大代表座谈或者参加活动"⟩
theorem rule_fcd7e591397f_14 (x : Request) :
    basis check_fcd7e591397f_14 x = .allowed ↔ established check_fcd7e591397f_14 x :=
  basis_iff check_fcd7e591397f_14 x
example : tests check_fcd7e591397f_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128665d022528
原文节选
第十五条（节选）　省人大专门委员会和省人大常委会办事机构及工作机构可以通过邀请参加活动和会议、征求意见、上门走访等方式联系省人大代表。
主体许可行为
-/
def check_fcd7e591397f_15 : Rule := ⟨.may, none, some "省人大专门委员会和省人大常委会办事机构及工作机构", "通过邀请参加活动和会议、征求意见、上门走访等方式联系省人大代表"⟩
theorem rule_fcd7e591397f_15 (x : Request) :
    basis check_fcd7e591397f_15 x = .allowed ↔ established check_fcd7e591397f_15 x :=
  basis_iff check_fcd7e591397f_15 x
example : tests check_fcd7e591397f_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十六条（节选）　提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意时，可以要求其再作答复。
条件许可行为
-/
def check_03894ebd38e9_36 : Rule := ⟨.may, some "提出质询案的常务委员会组成人员过半数对受质询机关的答复不满意时", none, "要求其再作答复"⟩
theorem rule_03894ebd38e9_36 (x : Request) :
    basis check_03894ebd38e9_36 x = .allowed ↔ established check_03894ebd38e9_36 x :=
  basis_iff check_03894ebd38e9_36 x
example : tests check_03894ebd38e9_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第四十一条（节选）　因特殊情况不能或者不宜使用表决器的，可以采用举手方式或者其他方式表决。
条件许可行为
-/
def check_03894ebd38e9_41 : Rule := ⟨.may, some "因特殊情况不能或者不宜使用表决器的", none, "采用举手方式或者其他方式表决"⟩
theorem rule_03894ebd38e9_41 (x : Request) :
    basis check_03894ebd38e9_41 x = .allowed ↔ established check_03894ebd38e9_41 x :=
  basis_iff check_03894ebd38e9_41 x
example : tests check_03894ebd38e9_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十二条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_0b5ffb63b6d9_52 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_0b5ffb63b6d9_52 (x : Request) :
    basis check_0b5ffb63b6d9_52 x = .allowed ↔ established check_0b5ffb63b6d9_52 x :=
  basis_iff check_0b5ffb63b6d9_52 x
example : tests check_0b5ffb63b6d9_52 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十九条（节选）　因特殊情况不能或者不宜使用表决器的，可以采用举手方式或者其他方式表决。
条件许可行为
-/
def check_0b5ffb63b6d9_59 : Rule := ⟨.may, some "因特殊情况不能或者不宜使用表决器的", none, "采用举手方式或者其他方式表决"⟩
theorem rule_0b5ffb63b6d9_59 (x : Request) :
    basis check_0b5ffb63b6d9_59 x = .allowed ↔ established check_0b5ffb63b6d9_59 x :=
  basis_iff check_0b5ffb63b6d9_59 x
example : tests check_0b5ffb63b6d9_59 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第六条（节选）　省人民政府公安机关可以统筹调配全省公安机关辅警配置额度。
主体许可行为
-/
def check_1f63e24732fc_6 : Rule := ⟨.may, none, some "省人民政府公安机关", "统筹调配全省公安机关辅警配置额度"⟩
theorem rule_1f63e24732fc_6 (x : Request) :
    basis check_1f63e24732fc_6 x = .allowed ↔ established check_1f63e24732fc_6 x :=
  basis_iff check_1f63e24732fc_6 x
example : tests check_1f63e24732fc_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省养老机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb20473c0b
原文节选
第三十二条（节选）　符合条件的，可以向有关主管部门申请纳入城乡医疗保险的定点医疗机构。
条件许可行为
-/
def check_0d894aa28dd8_32 : Rule := ⟨.may, some "符合条件的", none, "向有关主管部门申请纳入城乡医疗保险的定点医疗机构"⟩
theorem rule_0d894aa28dd8_32 (x : Request) :
    basis check_0d894aa28dd8_32 x = .allowed ↔ established check_0d894aa28dd8_32 x :=
  basis_iff check_0d894aa28dd8_32 x
example : tests check_0d894aa28dd8_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十六条（节选）　其他国家机关、社会团体、企业事业组织和公民可以向有地方性法规议案权的机关、人大常委会有关工作机构提出地方性法规草案建议稿。
主体许可行为
-/
def check_f96c7ddec92d_16 : Rule := ⟨.may, none, some "其他国家机关、社会团体、企业事业组织和公民", "向有地方性法规议案权的机关、人大常委会有关工作机构提出地方性法规草案建议稿"⟩
theorem rule_f96c7ddec92d_16 (x : Request) :
    basis check_f96c7ddec92d_16 x = .allowed ↔ established check_f96c7ddec92d_16 x :=
  basis_iff check_f96c7ddec92d_16 x
example : tests check_f96c7ddec92d_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十五条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究修改的，可以建议提案人修改完善后再向省人大常委会提出。
条件许可行为
-/
def check_f96c7ddec92d_35 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究修改的", none, "建议提案人修改完善后再向省人大常委会提出"⟩
theorem rule_f96c7ddec92d_35 (x : Request) :
    basis check_f96c7ddec92d_35 x = .allowed ↔ established check_f96c7ddec92d_35 x :=
  basis_iff check_f96c7ddec92d_35 x
example : tests check_f96c7ddec92d_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第七十四条（节选）　省人民代表大会有关专门委员会、常委会工作机构可以组织对有关省级地方性法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_f96c7ddec92d_74 : Rule := ⟨.may, none, some "省人民代表大会有关专门委员会、常委会工作机构", "组织对有关省级地方性法规或者法规中有关规定进行立法后评估"⟩
theorem rule_f96c7ddec92d_74 (x : Request) :
    basis check_f96c7ddec92d_74 x = .allowed ↔ established check_f96c7ddec92d_74 x :=
  basis_iff check_f96c7ddec92d_74 x
example : tests check_f96c7ddec92d_74 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第五条（节选）　劳动保障行政部门可以委托符合监察执法条件的组织实施劳动保障监察。
主体许可行为
-/
def check_5222498be841_5 : Rule := ⟨.may, none, some "劳动保障行政部门", "委托符合监察执法条件的组织实施劳动保障监察"⟩
theorem rule_5222498be841_5 (x : Request) :
    basis check_5222498be841_5 x = .allowed ↔ established check_5222498be841_5 x :=
  basis_iff check_5222498be841_5 x
example : tests check_5222498be841_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十七条（节选）　在本省离休、退休后出国定居的华侨回本省就医的，可以按照国家和本省有关规定享受离休、退休医疗待遇。
条件许可行为
-/
def check_ce186ae79d0c_17 : Rule := ⟨.may, some "在本省离休、退休后出国定居的华侨回本省就医的", none, "按照国家和本省有关规定享受离休、退休医疗待遇"⟩
theorem rule_ce186ae79d0c_17 (x : Request) :
    basis check_ce186ae79d0c_17 x = .allowed ↔ established check_ce186ae79d0c_17 x :=
  basis_iff check_ce186ae79d0c_17 x
example : tests check_ce186ae79d0c_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十条（节选）　党政机关、企业、事业单位可以单独或者联合划分选区。
主体许可行为
-/
def check_0c99e12c1a6d_20 : Rule := ⟨.may, none, some "党政机关、企业、事业单位", "单独或者联合划分选区"⟩
theorem rule_0c99e12c1a6d_20 (x : Request) :
    basis check_0c99e12c1a6d_20 x = .allowed ↔ established check_0c99e12c1a6d_20 x :=
  basis_iff check_0c99e12c1a6d_20 x
example : tests check_0c99e12c1a6d_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第八条（节选）　国家安全机关可以会同有关地方人民政府、行业主管部门开展联合指导和督促检查。
主体许可行为
-/
def check_6023e6f6b01e_8 : Rule := ⟨.may, none, some "国家安全机关", "会同有关地方人民政府、行业主管部门开展联合指导和督促检查"⟩
theorem rule_6023e6f6b01e_8 (x : Request) :
    basis check_6023e6f6b01e_8 x = .allowed ↔ established check_6023e6f6b01e_8 x :=
  basis_iff check_6023e6f6b01e_8 x
example : tests check_6023e6f6b01e_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第十条（节选）　有关单位或者个人对古树名木的鉴定有异议的，可以向省古树名木主管部门提出。
条件许可行为
-/
def check_615757c8efba_10 : Rule := ⟨.may, some "有关单位或者个人对古树名木的鉴定有异议的", none, "向省古树名木主管部门提出"⟩
theorem rule_615757c8efba_10 (x : Request) :
    basis check_615757c8efba_10 x = .allowed ↔ established check_615757c8efba_10 x :=
  basis_iff check_615757c8efba_10 x
example : tests check_615757c8efba_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十条（节选）　捐资、认养古树名木的单位或者个人可以在古树名木保护牌中享有一定期限的署名权。
主体许可行为
-/
def check_615757c8efba_20 : Rule := ⟨.may, none, some "捐资、认养古树名木的单位或者个人", "在古树名木保护牌中享有一定期限的署名权"⟩
theorem rule_615757c8efba_20 (x : Request) :
    basis check_615757c8efba_20 x = .allowed ↔ established check_615757c8efba_20 x :=
  basis_iff check_615757c8efba_20 x
example : tests check_615757c8efba_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4000dd2289e
原文节选
第二十六条（节选）　采取防护措施后仍无法消除危害的，可以采取修剪、移植等处理措施。
条件许可行为
-/
def check_615757c8efba_26 : Rule := ⟨.may, some "采取防护措施后仍无法消除危害的", none, "采取修剪、移植等处理措施"⟩
theorem rule_615757c8efba_26 (x : Request) :
    basis check_615757c8efba_26 x = .allowed ↔ established check_615757c8efba_26 x :=
  basis_iff check_615757c8efba_26 x
example : tests check_615757c8efba_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第十九条（节选）　县级以上人大常委会预算工作机构可以选取部分部门预算、项目资金进行重点监督。
主体许可行为
-/
def check_3becb9c2f46d_19 : Rule := ⟨.may, none, some "县级以上人大常委会预算工作机构", "选取部分部门预算、项目资金进行重点监督"⟩
theorem rule_3becb9c2f46d_19 (x : Request) :
    basis check_3becb9c2f46d_19 x = .allowed ↔ established check_3becb9c2f46d_19 x :=
  basis_iff check_3becb9c2f46d_19 x
example : tests check_3becb9c2f46d_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省各级人民代表大会及其常务委员会审查监督预算条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0085418054a5
原文节选
第三十一条（节选）　审计查出问题涉及下级人民政府的，可以与下级人大常委会协同开展监督。
条件许可行为
-/
def check_3becb9c2f46d_31 : Rule := ⟨.may, some "审计查出问题涉及下级人民政府的", none, "与下级人大常委会协同开展监督"⟩
theorem rule_3becb9c2f46d_31 (x : Request) :
    basis check_3becb9c2f46d_31 x = .allowed ↔ established check_3becb9c2f46d_31 x :=
  basis_iff check_3becb9c2f46d_31 x
example : tests check_3becb9c2f46d_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十六条（节选）　组织编纂的地方志工作机构可以根据有关规定向参与编纂的人员支付适当报酬。
主体许可行为
-/
def check_2cb58eb95cb1_16 : Rule := ⟨.may, none, some "组织编纂的地方志工作机构", "根据有关规定向参与编纂的人员支付适当报酬"⟩
theorem rule_2cb58eb95cb1_16 (x : Request) :
    basis check_2cb58eb95cb1_16 x = .allowed ↔ established check_2cb58eb95cb1_16 x :=
  basis_iff check_2cb58eb95cb1_16 x
example : tests check_2cb58eb95cb1_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十七条（节选）　具备条件的，可以建设方志馆。
条件许可行为
-/
def check_2cb58eb95cb1_17 : Rule := ⟨.may, some "具备条件的", none, "建设方志馆"⟩
theorem rule_2cb58eb95cb1_17 (x : Request) :
    basis check_2cb58eb95cb1_17 x = .allowed ↔ established check_2cb58eb95cb1_17 x :=
  basis_iff check_2cb58eb95cb1_17 x
example : tests check_2cb58eb95cb1_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d35fb439b
原文节选
第六十条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_062b51c15ee9_60 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_062b51c15ee9_60 (x : Request) :
    basis check_062b51c15ee9_60 x = .allowed ↔ established check_062b51c15ee9_60 x :=
  basis_iff check_062b51c15ee9_60 x
example : tests check_062b51c15ee9_60 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十条（节选）　对劳动争议仲裁机构裁决不服的，可以向人民法院提起诉讼。
条件许可行为
-/
def check_42f4603e0bfc_30 : Rule := ⟨.may, some "对劳动争议仲裁机构裁决不服的", none, "向人民法院提起诉讼"⟩
theorem rule_42f4603e0bfc_30 (x : Request) :
    basis check_42f4603e0bfc_30 x = .allowed ↔ established check_42f4603e0bfc_30 x :=
  basis_iff check_42f4603e0bfc_30 x
example : tests check_42f4603e0bfc_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第三十四条（节选）　省人民政府可以按照国家规定对不纳入基本医疗保险基金支付的范围适时进行调整。
主体许可行为
-/
def check_42f4603e0bfc_34 : Rule := ⟨.may, none, some "省人民政府", "按照国家规定对不纳入基本医疗保险基金支付的范围适时进行调整"⟩
theorem rule_42f4603e0bfc_34 (x : Request) :
    basis check_42f4603e0bfc_34 x = .allowed ↔ established check_42f4603e0bfc_34 x :=
  basis_iff check_42f4603e0bfc_34 x
example : tests check_42f4603e0bfc_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十二条（节选）　用人单位和个人有权对医疗保险费征收机构的基本医疗保险费征收工作、医疗保障经办机构的基本医疗保险工作进行监督；
主体权利行使
-/
def check_42f4603e0bfc_42 : Rule := ⟨.right, none, some "用人单位和个人", "对医疗保险费征收机构的基本医疗保险费征收工作、医疗保障经办机构的基本医疗保险工作进行监督"⟩
theorem rule_42f4603e0bfc_42 (x : Request) :
    basis check_42f4603e0bfc_42 x = .entitled ↔ established check_42f4603e0bfc_42 x :=
  basis_iff check_42f4603e0bfc_42 x
example : tests check_42f4603e0bfc_42 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十三条（节选）　用人单位有权查询缴纳基本医疗保险费的情况；
主体权利行使
-/
def check_42f4603e0bfc_43 : Rule := ⟨.right, none, some "用人单位", "查询缴纳基本医疗保险费的情况"⟩
theorem rule_42f4603e0bfc_43 (x : Request) :
    basis check_42f4603e0bfc_43 x = .entitled ↔ established check_42f4603e0bfc_43 x :=
  basis_iff check_42f4603e0bfc_43 x
example : tests check_42f4603e0bfc_43 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第四十四条（节选）　用人单位和个人有权对基本医疗保险费征收、基本医疗保险待遇给付中的违法行为进行举报。
主体权利行使
-/
def check_42f4603e0bfc_44 : Rule := ⟨.right, none, some "用人单位和个人", "对基本医疗保险费征收、基本医疗保险待遇给付中的违法行为进行举报"⟩
theorem rule_42f4603e0bfc_44 (x : Request) :
    basis check_42f4603e0bfc_44 x = .entitled ↔ established check_42f4603e0bfc_44 x :=
  basis_iff check_42f4603e0bfc_44 x
example : tests check_42f4603e0bfc_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十二条（节选）　用人单位或者个人对医疗保险费征收机构、医疗保障行政部门或者经办机构作出的征收基本医疗保险费及利息、滞纳金、处罚、协议管理处理等决定不服的，可以依法申请行政复议、提起行政诉讼。
条件许可行为
-/
def check_42f4603e0bfc_52 : Rule := ⟨.may, some "用人单位或者个人对医疗保险费征收机构、医疗保障行政部门或者经办机构作出的征收基本医疗保险费及利息、滞纳金、处罚、协议管理处理等决定不服的", none, "依法申请行政复议、提起行政诉讼"⟩
theorem rule_42f4603e0bfc_52 (x : Request) :
    basis check_42f4603e0bfc_52 x = .allowed ↔ established check_42f4603e0bfc_52 x :=
  basis_iff check_42f4603e0bfc_52 x
example : tests check_42f4603e0bfc_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cf4b722a64c5a
原文节选
第二十五条（节选）　用人单位和从业人员有权按照规定查询失业保险费缴费记录。
主体权利行使
-/
def check_5be887f8ce9a_25 : Rule := ⟨.right, none, some "用人单位和从业人员", "按照规定查询失业保险费缴费记录"⟩
theorem rule_5be887f8ce9a_25 (x : Request) :
    basis check_5be887f8ce9a_25 x = .entitled ↔ established check_5be887f8ce9a_25 x :=
  basis_iff check_5be887f8ce9a_25 x
example : tests check_5be887f8ce9a_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十七条（节选）　从业人员享受计划生育手术休假的，可以按照国家和本省规定享受生育津贴。
条件许可行为
-/
def check_fb8c9920aa3f_17 : Rule := ⟨.may, some "从业人员享受计划生育手术休假的", none, "按照国家和本省规定享受生育津贴"⟩
theorem rule_fb8c9920aa3f_17 (x : Request) :
    basis check_fb8c9920aa3f_17 x = .allowed ↔ established check_fb8c9920aa3f_17 x :=
  basis_iff check_fb8c9920aa3f_17 x
example : tests check_fb8c9920aa3f_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第二十六条（节选）　用人单位和从业人员有权就有关生育保险争议依法申请行政复议或者提起行政诉讼。
主体权利行使
-/
def check_fb8c9920aa3f_26 : Rule := ⟨.right, none, some "用人单位和从业人员", "就有关生育保险争议依法申请行政复议或者提起行政诉讼"⟩
theorem rule_fb8c9920aa3f_26 (x : Request) :
    basis check_fb8c9920aa3f_26 x = .entitled ↔ established check_fb8c9920aa3f_26 x :=
  basis_iff check_fb8c9920aa3f_26 x
example : tests check_fb8c9920aa3f_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第三十条（节选）　因树木生长影响管线、交通设施等公共设施安全的，管线或者交通设施管理单位可以向市、县、自治县人民政府园林绿化主管部门提出修剪请求。
条件许可行为
-/
def check_aeadc4615c3a_30 : Rule := ⟨.may, some "因树木生长影响管线、交通设施等公共设施安全的", some "管线或者交通设施管理单位", "向市、县、自治县人民政府园林绿化主管部门提出修剪请求"⟩
theorem rule_aeadc4615c3a_30 (x : Request) :
    basis check_aeadc4615c3a_30 x = .allowed ↔ established check_aeadc4615c3a_30 x :=
  basis_iff check_aeadc4615c3a_30 x
example : tests check_aeadc4615c3a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十五条（节选）　境外商事调解机构可以依照国家有关规定参与商事调解。
主体许可行为
-/
def check_efdd6ec6e3bf_15 : Rule := ⟨.may, none, some "境外商事调解机构", "依照国家有关规定参与商事调解"⟩
theorem rule_efdd6ec6e3bf_15 (x : Request) :
    basis check_efdd6ec6e3bf_15 x = .allowed ↔ established check_efdd6ec6e3bf_15 x :=
  basis_iff check_efdd6ec6e3bf_15 x
example : tests check_efdd6ec6e3bf_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第十六条（节选）　律师事务所、基层法律服务所、公证机构和司法鉴定机构等公共法律服务组织可以提供纠纷调解服务或者参与纠纷调解工作。
主体许可行为
-/
def check_efdd6ec6e3bf_16 : Rule := ⟨.may, none, some "律师事务所、基层法律服务所、公证机构和司法鉴定机构等公共法律服务组织", "提供纠纷调解服务或者参与纠纷调解工作"⟩
theorem rule_efdd6ec6e3bf_16 (x : Request) :
    basis check_efdd6ec6e3bf_16 x = .allowed ↔ established check_efdd6ec6e3bf_16 x :=
  basis_iff check_efdd6ec6e3bf_16 x
example : tests check_efdd6ec6e3bf_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十条（节选）　当事人可以通过线下或者线上平台办理化解纠纷申请、协商、调解、行政裁决、仲裁、诉讼等事务。
主体许可行为
-/
def check_efdd6ec6e3bf_20 : Rule := ⟨.may, none, some "当事人", "通过线下或者线上平台办理化解纠纷申请、协商、调解、行政裁决、仲裁、诉讼等事务"⟩
theorem rule_efdd6ec6e3bf_20 (x : Request) :
    basis check_efdd6ec6e3bf_20 x = .allowed ↔ established check_efdd6ec6e3bf_20 x :=
  basis_iff check_efdd6ec6e3bf_20 x
example : tests check_efdd6ec6e3bf_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第二十四条（节选）　涉及劳动争议的，可以向企业劳动争议调解委员会、人民调解组织或者在乡镇、街道设立的具有劳动争议调解职能的组织提出调解申请。
条件许可行为
-/
def check_efdd6ec6e3bf_24 : Rule := ⟨.may, some "涉及劳动争议的", none, "向企业劳动争议调解委员会、人民调解组织或者在乡镇、街道设立的具有劳动争议调解职能的组织提出调解申请"⟩
theorem rule_efdd6ec6e3bf_24 (x : Request) :
    basis check_efdd6ec6e3bf_24 x = .allowed ↔ established check_efdd6ec6e3bf_24 x :=
  basis_iff check_efdd6ec6e3bf_24 x
example : tests check_efdd6ec6e3bf_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十条（节选）　仲裁机构对民商事纠纷作出裁决前，可以引导当事人和解或者调解。
条件许可行为
-/
def check_efdd6ec6e3bf_30 : Rule := ⟨.may, some "仲裁机构对民商事纠纷作出裁决前", none, "引导当事人和解或者调解"⟩
theorem rule_efdd6ec6e3bf_30 (x : Request) :
    basis check_efdd6ec6e3bf_30 x = .allowed ↔ established check_efdd6ec6e3bf_30 x :=
  basis_iff check_efdd6ec6e3bf_30 x
example : tests check_efdd6ec6e3bf_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第二十五条（节选）　公民、法人和其他组织可以通过全省统一的政务数据开放平台免费获取无条件开放的政务信息资源。
主体许可行为
-/
def check_9693e8ff41f2_25 : Rule := ⟨.may, none, some "公民、法人和其他组织", "通过全省统一的政务数据开放平台免费获取无条件开放的政务信息资源"⟩
theorem rule_9693e8ff41f2_25 (x : Request) :
    basis check_9693e8ff41f2_25 x = .allowed ↔ established check_9693e8ff41f2_25 x :=
  basis_iff check_9693e8ff41f2_25 x
example : tests check_9693e8ff41f2_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第十一条（节选）　妇女在孕期或者哺乳期不适应原工作岗位的，可以与用人单位协商调整该期间的工作岗位或者改善相应的工作条件。
条件许可行为
-/
def check_ca28d14acef3_11 : Rule := ⟨.may, some "妇女在孕期或者哺乳期不适应原工作岗位的", none, "与用人单位协商调整该期间的工作岗位或者改善相应的工作条件"⟩
theorem rule_ca28d14acef3_11 (x : Request) :
    basis check_ca28d14acef3_11 x = .allowed ↔ established check_ca28d14acef3_11 x :=
  basis_iff check_ca28d14acef3_11 x
example : tests check_ca28d14acef3_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128628ca12198
原文节选
第二条（节选）　市、县（区）、自治县人民政府可以对本行政区域内义务教育免收或者减收的费用项目作出规定。
主体许可行为
-/
def check_ad1ec645f7f7_2 : Rule := ⟨.may, none, some "市、县（区）、自治县人民政府", "对本行政区域内义务教育免收或者减收的费用项目作出规定"⟩
theorem rule_ad1ec645f7f7_2 (x : Request) :
    basis check_ad1ec645f7f7_2 x = .allowed ↔ established check_ad1ec645f7f7_2 x :=
  basis_iff check_ad1ec645f7f7_2 x
example : tests check_ad1ec645f7f7_2 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f6dbf72e6
原文节选
第十五条（节选）　当事人可以向人民调解委员会申请调解；
主体许可行为
-/
def check_78e0ec4873ab_15 : Rule := ⟨.may, none, some "当事人", "向人民调解委员会申请调解"⟩
theorem rule_78e0ec4873ab_15 (x : Request) :
    basis check_78e0ec4873ab_15 x = .allowed ↔ established check_78e0ec4873ab_15 x :=
  basis_iff check_78e0ec4873ab_15 x
example : tests check_78e0ec4873ab_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f7a811ea9
原文节选
第三十五条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_a51a2802384c_35 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_a51a2802384c_35 (x : Request) :
    basis check_a51a2802384c_35 x = .allowed ↔ established check_a51a2802384c_35 x :=
  basis_iff check_a51a2802384c_35 x
example : tests check_a51a2802384c_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第三十三条（节选）　县级以上人民政府农业、林业主管部门和乡（镇）人民政府对土地承包和承包合同管理依法实施监督检查时，有权要求被检查单位或者个人提供有关土地承包的文件或者资料。
条件权利行使
-/
def check_12f4262db827_33 : Rule := ⟨.right, some "县级以上人民政府农业、林业主管部门和乡（镇）人民政府对土地承包和承包合同管理依法实施监督检查时", none, "要求被检查单位或者个人提供有关土地承包的文件或者资料"⟩
theorem rule_12f4262db827_33 (x : Request) :
    basis check_12f4262db827_33 x = .entitled ↔ established check_12f4262db827_33 x :=
  basis_iff check_12f4262db827_33 x
example : tests check_12f4262db827_33 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四条（节选）　人民政府、人民法院、人民检察院可以向本级人大常委会要求报告专项工作或者提出对有关法律、法规实施情况进行检查的建议。
主体许可行为
-/
def check_2bb9efee1002_4 : Rule := ⟨.may, none, some "人民政府、人民法院、人民检察院", "向本级人大常委会要求报告专项工作或者提出对有关法律、法规实施情况进行检查的建议"⟩
theorem rule_2bb9efee1002_4 (x : Request) :
    basis check_2bb9efee1002_4 x = .allowed ↔ established check_2bb9efee1002_4 x :=
  basis_iff check_2bb9efee1002_4 x
example : tests check_2bb9efee1002_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第八条（节选）　调研时，可以邀请本级人大常委会组成人员、本级人大代表和有关专业人员参加。
条件许可行为
-/
def check_2bb9efee1002_8 : Rule := ⟨.may, some "调研时", none, "邀请本级人大常委会组成人员、本级人大代表和有关专业人员参加"⟩
theorem rule_2bb9efee1002_8 (x : Request) :
    basis check_2bb9efee1002_8 x = .allowed ↔ established check_2bb9efee1002_8 x :=
  basis_iff check_2bb9efee1002_8 x
example : tests check_2bb9efee1002_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十一条（节选）　专项工作报告内容仅涉及人民政府一个部门工作的，人民政府可以委托有关部门主要负责人报告。
条件许可行为
-/
def check_2bb9efee1002_11 : Rule := ⟨.may, some "专项工作报告内容仅涉及人民政府一个部门工作的", some "人民政府", "委托有关部门主要负责人报告"⟩
theorem rule_2bb9efee1002_11 (x : Request) :
    basis check_2bb9efee1002_11 x = .allowed ↔ established check_2bb9efee1002_11 x :=
  basis_iff check_2bb9efee1002_11 x
example : tests check_2bb9efee1002_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十二条（节选）　人大常委会会议审议议案和有关报告时，人大常委会组成人员可以就有关事项向本级人民政府及相关部门、人民法院、人民检察院提出询问。
条件许可行为
-/
def check_2bb9efee1002_32 : Rule := ⟨.may, some "人大常委会会议审议议案和有关报告时", some "人大常委会组成人员", "就有关事项向本级人民政府及相关部门、人民法院、人民检察院提出询问"⟩
theorem rule_2bb9efee1002_32 (x : Request) :
    basis check_2bb9efee1002_32 x = .allowed ↔ established check_2bb9efee1002_32 x :=
  basis_iff check_2bb9efee1002_32 x
example : tests check_2bb9efee1002_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十九条（节选）　对本行政区域内依法行使管理职能的垂直管理部门进行执法检查的，人大常委会可以将执法检查报告和审议意见向其上级主管机关通报。
条件许可行为
-/
def check_2bb9efee1002_49 : Rule := ⟨.may, some "对本行政区域内依法行使管理职能的垂直管理部门进行执法检查的", some "人大常委会", "将执法检查报告和审议意见向其上级主管机关通报"⟩
theorem rule_2bb9efee1002_49 (x : Request) :
    basis check_2bb9efee1002_49 x = .allowed ↔ established check_2bb9efee1002_49 x :=
  basis_iff check_2bb9efee1002_49 x
example : tests check_2bb9efee1002_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第五十一条（节选）　人大常委会可以通过情况通报会、本级人大常委会工作报告、本级人大常委会会刊、人大常委会公开发行的刊物、信函、电子邮件等方式向本级人民代表大会代表通报。
主体许可行为
-/
def check_2bb9efee1002_51 : Rule := ⟨.may, none, some "人大常委会", "通过情况通报会、本级人大常委会工作报告、本级人大常委会会刊、人大常委会公开发行的刊物、信函、电子邮件等方式向本级人民代表大会代表通报"⟩
theorem rule_2bb9efee1002_51 (x : Request) :
    basis check_2bb9efee1002_51 x = .allowed ↔ established check_2bb9efee1002_51 x :=
  basis_iff check_2bb9efee1002_51 x
example : tests check_2bb9efee1002_51 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第九条（节选）　县级以上人民政府可以根据需要组织安排符合条件的高校毕业生和登记失业青年进行就业见习。
主体许可行为
-/
def check_b63f335a2243_9 : Rule := ⟨.may, none, some "县级以上人民政府", "根据需要组织安排符合条件的高校毕业生和登记失业青年进行就业见习"⟩
theorem rule_b63f335a2243_9 (x : Request) :
    basis check_b63f335a2243_9 x = .allowed ↔ established check_b63f335a2243_9 x :=
  basis_iff check_b63f335a2243_9 x
example : tests check_b63f335a2243_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第三十条（节选）　就业困难人员、进城务工的农村劳动者通过国家规定实行就业准入制度的特殊工种初次职业技能鉴定、取得职业资格证书的，可以按照规定向所在地人力资源社会保障行政部门申请一次性职业技能鉴定补贴。
条件许可行为
-/
def check_b63f335a2243_30 : Rule := ⟨.may, some "就业困难人员、进城务工的农村劳动者通过国家规定实行就业准入制度的特殊工种初次职业技能鉴定、取得职业资格证书的", none, "按照规定向所在地人力资源社会保障行政部门申请一次性职业技能鉴定补贴"⟩
theorem rule_b63f335a2243_30 (x : Request) :
    basis check_b63f335a2243_30 x = .allowed ↔ established check_b63f335a2243_30 x :=
  basis_iff check_b63f335a2243_30 x
example : tests check_b63f335a2243_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国政府采购法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efbb4b2f8b
原文节选
第四十八条（节选）　省人民政府可以根据本办法制定相关规定。
主体许可行为
-/
def check_fcd4a79e07d1_48 : Rule := ⟨.may, none, some "省人民政府", "根据本办法制定相关规定"⟩
theorem rule_fcd4a79e07d1_48 (x : Request) :
    basis check_fcd4a79e07d1_48 x = .allowed ↔ established check_fcd4a79e07d1_48 x :=
  basis_iff check_fcd4a79e07d1_48 x
example : tests check_fcd4a79e07d1_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第四条（节选）　村民委员会可以根据实际需要决定设立人民调解、治安保卫、公共卫生、人居环境、老年人和妇女儿童工作等委员会。
主体许可行为
-/
def check_c0a2890281fb_4 : Rule := ⟨.may, none, some "村民委员会", "根据实际需要决定设立人民调解、治安保卫、公共卫生、人居环境、老年人和妇女儿童工作等委员会"⟩
theorem rule_c0a2890281fb_4 (x : Request) :
    basis check_c0a2890281fb_4 x = .allowed ↔ established check_c0a2890281fb_4 x :=
  basis_iff check_c0a2890281fb_4 x
example : tests check_c0a2890281fb_4 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十六条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_f3c812443516_26 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_f3c812443516_26 (x : Request) :
    basis check_f3c812443516_26 x = .allowed ↔ established check_f3c812443516_26 x :=
  basis_iff check_f3c812443516_26 x
example : tests check_f3c812443516_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十五条（节选）　市、县、自治县、市辖区消费者组织可以在有条件的乡(镇)、农场建立分支机构；
主体许可行为
-/
def check_f748abf5ed92_25 : Rule := ⟨.may, none, some "市、县、自治县、市辖区消费者组织", "在有条件的乡(镇)、农场建立分支机构"⟩
theorem rule_f748abf5ed92_25 (x : Request) :
    basis check_f748abf5ed92_25 x = .allowed ↔ established check_f748abf5ed92_25 x :=
  basis_iff check_f748abf5ed92_25 x
example : tests check_f748abf5ed92_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十条（节选）　高等职业学校可以采取多种形式从普通高中毕业生、中等职业学校毕业生以及具有同等学历的人员中招生。
主体许可行为
-/
def check_467d15cffff0_10 : Rule := ⟨.may, none, some "高等职业学校", "采取多种形式从普通高中毕业生、中等职业学校毕业生以及具有同等学历的人员中招生"⟩
theorem rule_467d15cffff0_10 (x : Request) :
    basis check_467d15cffff0_10 x = .allowed ↔ established check_467d15cffff0_10 x :=
  basis_iff check_467d15cffff0_10 x
example : tests check_467d15cffff0_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第四十六条（节选）　道路交通事故社会救助基金管理机构有权向交通事故责任人追偿。
主体权利行使
-/
def check_e83476478a4d_46 : Rule := ⟨.right, none, some "道路交通事故社会救助基金管理机构", "向交通事故责任人追偿"⟩
theorem rule_e83476478a4d_46 (x : Request) :
    basis check_e83476478a4d_46 x = .entitled ↔ established check_e83476478a4d_46 x :=
  basis_iff check_e83476478a4d_46 x
example : tests check_e83476478a4d_46 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第十九条（节选）　审计机关审计时，有权要求被审计单位提供相关资料、电子数据和计算机技术文档。
条件权利行使
-/
def check_c1ad6430e66b_19 : Rule := ⟨.right, some "审计机关审计时", none, "要求被审计单位提供相关资料、电子数据和计算机技术文档"⟩
theorem rule_c1ad6430e66b_19 (x : Request) :
    basis check_c1ad6430e66b_19 x = .entitled ↔ established check_c1ad6430e66b_19 x :=
  basis_iff check_c1ad6430e66b_19 x
example : tests check_c1ad6430e66b_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第三十条（节选）　审计机关有权对与建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货等单位取得建设项目资金的真实、合法情况进行调查。
主体权利行使
-/
def check_c1ad6430e66b_30 : Rule := ⟨.right, none, some "审计机关", "对与建设项目直接有关的建设、勘察、设计、施工、监理、采购、供货等单位取得建设项目资金的真实、合法情况进行调查"⟩
theorem rule_c1ad6430e66b_30 (x : Request) :
    basis check_c1ad6430e66b_30 x = .entitled ↔ established check_c1ad6430e66b_30 x :=
  basis_iff check_c1ad6430e66b_30 x
example : tests check_c1ad6430e66b_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十七条（节选）　审计机关可以就有关审计事项向政府有关部门通报或者依法向社会公布审计结果。
主体许可行为
-/
def check_c1ad6430e66b_57 : Rule := ⟨.may, none, some "审计机关", "就有关审计事项向政府有关部门通报或者依法向社会公布审计结果"⟩
theorem rule_c1ad6430e66b_57 (x : Request) :
    basis check_c1ad6430e66b_57 x = .allowed ↔ established check_c1ad6430e66b_57 x :=
  basis_iff check_c1ad6430e66b_57 x
example : tests check_c1ad6430e66b_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第六十一条（节选）　被审计单位对审计机关作出有关财务收支的审计决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_c1ad6430e66b_61 : Rule := ⟨.may, some "被审计单位对审计机关作出有关财务收支的审计决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_c1ad6430e66b_61 (x : Request) :
    basis check_c1ad6430e66b_61 x = .allowed ↔ established check_c1ad6430e66b_61 x :=
  basis_iff check_c1ad6430e66b_61 x
example : tests check_c1ad6430e66b_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第九条（节选）　国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织可以组织本单位、本系统、本社区的志愿者开展志愿服务活动；
主体许可行为
-/
def check_6f1dcee04ca7_9 : Rule := ⟨.may, none, some "国家机关、人民团体、企业事业单位、基层群众性自治组织和其他社会组织", "组织本单位、本系统、本社区的志愿者开展志愿服务活动"⟩
theorem rule_6f1dcee04ca7_9 (x : Request) :
    basis check_6f1dcee04ca7_9 x = .allowed ↔ established check_6f1dcee04ca7_9 x :=
  basis_iff check_6f1dcee04ca7_9 x
example : tests check_6f1dcee04ca7_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第十一条（节选）　志愿服务组织可以招募志愿者。
主体许可行为
-/
def check_6f1dcee04ca7_11 : Rule := ⟨.may, none, some "志愿服务组织", "招募志愿者"⟩
theorem rule_6f1dcee04ca7_11 (x : Request) :
    basis check_6f1dcee04ca7_11 x = .allowed ↔ established check_6f1dcee04ca7_11 x :=
  basis_iff check_6f1dcee04ca7_11 x
example : tests check_6f1dcee04ca7_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第四十三条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议；
主体权利行使
-/
def check_d75aef215379_43 : Rule := ⟨.right, none, some "任何单位和个人", "对文明行为促进工作提出意见和建议"⟩
theorem rule_d75aef215379_43 (x : Request) :
    basis check_d75aef215379_43 x = .entitled ↔ established check_d75aef215379_43 x :=
  basis_iff check_d75aef215379_43 x
example : tests check_d75aef215379_43 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第五十二条（节选）　违法行为人按规定完成社会服务的，可以折抵处罚。
条件许可行为
-/
def check_d75aef215379_52 : Rule := ⟨.may, some "违法行为人按规定完成社会服务的", none, "折抵处罚"⟩
theorem rule_d75aef215379_52 (x : Request) :
    basis check_d75aef215379_52 x = .allowed ↔ established check_d75aef215379_52 x :=
  basis_iff check_d75aef215379_52 x
example : tests check_d75aef215379_52 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十一条（节选）　设置公众移动通信基站的，电信运营企业可以在申请时向省人民政府无线电主管部门作出符合国家规定条件的承诺。
条件许可行为
-/
def check_f42452526143_21 : Rule := ⟨.may, some "设置公众移动通信基站的", some "电信运营企业", "在申请时向省人民政府无线电主管部门作出符合国家规定条件的承诺"⟩
theorem rule_f42452526143_21 (x : Request) :
    basis check_f42452526143_21 x = .allowed ↔ established check_f42452526143_21 x :=
  basis_iff check_f42452526143_21 x
example : tests check_f42452526143_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十条（节选）　省人民政府可以授权省人民政府无线电主管部门对本省范围内的无线电通信基站共建共享事宜进行统筹协调。
主体许可行为
-/
def check_f42452526143_30 : Rule := ⟨.may, none, some "省人民政府", "授权省人民政府无线电主管部门对本省范围内的无线电通信基站共建共享事宜进行统筹协调"⟩
theorem rule_f42452526143_30 (x : Request) :
    basis check_f42452526143_30 x = .allowed ↔ established check_f42452526143_30 x :=
  basis_iff check_f42452526143_30 x
example : tests check_f42452526143_30 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十一条（节选）　依法设置、使用的无线电台（站）受到有害干扰时，可以向省人民政府无线电主管部门投诉。
条件许可行为
-/
def check_f42452526143_41 : Rule := ⟨.may, some "依法设置、使用的无线电台（站）受到有害干扰时", none, "向省人民政府无线电主管部门投诉"⟩
theorem rule_f42452526143_41 (x : Request) :
    basis check_f42452526143_41 x = .allowed ↔ established check_f42452526143_41 x :=
  basis_iff check_f42452526143_41 x
example : tests check_f42452526143_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第五十一条（节选）　任何单位或者个人有权投诉、举报非法占用无线电频谱资源、破坏电磁环境、扰乱无线电波秩序的行为。
主体权利行使
-/
def check_f42452526143_51 : Rule := ⟨.right, none, some "任何单位或者个人", "投诉、举报非法占用无线电频谱资源、破坏电磁环境、扰乱无线电波秩序的行为"⟩
theorem rule_f42452526143_51 (x : Request) :
    basis check_f42452526143_51 x = .entitled ↔ established check_f42452526143_51 x :=
  basis_iff check_f42452526143_51 x
example : tests check_f42452526143_51 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第十条（节选）　县级以上人民政府生态环境主管部门可以在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测；
主体许可行为
-/
def check_020c32d3a2f5_10 : Rule := ⟨.may, none, some "县级以上人民政府生态环境主管部门", "在机动车集中停放地、维修地和重型汽车使用地对在用机动车的大气污染物排放状况、排放控制系统运行情况进行监督抽测"⟩
theorem rule_020c32d3a2f5_10 (x : Request) :
    basis check_020c32d3a2f5_10 x = .allowed ↔ established check_020c32d3a2f5_10 x :=
  basis_iff check_020c32d3a2f5_10 x
example : tests check_020c32d3a2f5_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第三条（节选）　省人民政府和有关市、县、自治县人民政府的环境保护主管部门以及其他有关主管部门可以将涉及松涛水库管理的行政处罚权委托松涛水利工程管理机构实施。
主体许可行为
-/
def check_112288aac7f6_3 : Rule := ⟨.may, none, some "省人民政府和有关市、县、自治县人民政府的环境保护主管部门以及其他有关主管部门", "将涉及松涛水库管理的行政处罚权委托松涛水利工程管理机构实施"⟩
theorem rule_112288aac7f6_3 (x : Request) :
    basis check_112288aac7f6_3 x = .allowed ↔ established check_112288aac7f6_3 x :=
  basis_iff check_112288aac7f6_3 x
example : tests check_112288aac7f6_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十条（节选）　公民、法人和其他组织发现任何单位和个人有污染水环境行为的，有权向县级以上人民政府环境保护主管部门或者其他负有水环境保护监督管理职责的部门投诉举报。
条件权利行使
-/
def check_92329498e39f_10 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染水环境行为的", none, "向县级以上人民政府环境保护主管部门或者其他负有水环境保护监督管理职责的部门投诉举报"⟩
theorem rule_92329498e39f_10 (x : Request) :
    basis check_92329498e39f_10 x = .entitled ↔ established check_92329498e39f_10 x :=
  basis_iff check_92329498e39f_10 x
example : tests check_92329498e39f_10 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十七条（节选）　企业可以对检查要求提出异议。
主体许可行为
-/
def check_ea681ae97780_17 : Rule := ⟨.may, none, some "企业", "对检查要求提出异议"⟩
theorem rule_ea681ae97780_17 (x : Request) :
    basis check_ea681ae97780_17 x = .allowed ↔ established check_ea681ae97780_17 x :=
  basis_iff check_ea681ae97780_17 x
example : tests check_ea681ae97780_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第二十六条（节选）　燃气用户或者燃气经营者对燃气计量装置准确度有异议的，可以申请法定计量检定机构检定。
条件许可行为
-/
def check_1f668803a248_26 : Rule := ⟨.may, some "燃气用户或者燃气经营者对燃气计量装置准确度有异议的", none, "申请法定计量检定机构检定"⟩
theorem rule_1f668803a248_26 (x : Request) :
    basis check_1f668803a248_26 x = .allowed ↔ established check_1f668803a248_26 x :=
  basis_iff check_1f668803a248_26 x
example : tests check_1f668803a248_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第二十八条（节选）　省人民政府可以根据本规定制定具体的实施办法。
主体许可行为
-/
def check_d6b24cae87af_28 : Rule := ⟨.may, none, some "省人民政府", "根据本规定制定具体的实施办法"⟩
theorem rule_d6b24cae87af_28 (x : Request) :
    basis check_d6b24cae87af_28 x = .allowed ↔ established check_d6b24cae87af_28 x :=
  basis_iff check_d6b24cae87af_28 x
example : tests check_d6b24cae87af_28 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第五条（节选）　市、县、自治县人民政府可以根据本地区生态功能定位、本级财力状况等因素扩大生态保护补偿范围和提高补偿标准。
主体许可行为
-/
def check_edc8d98f497f_5 : Rule := ⟨.may, none, some "市、县、自治县人民政府", "根据本地区生态功能定位、本级财力状况等因素扩大生态保护补偿范围和提高补偿标准"⟩
theorem rule_edc8d98f497f_5 (x : Request) :
    basis check_edc8d98f497f_5 x = .allowed ↔ established check_edc8d98f497f_5 x :=
  basis_iff check_edc8d98f497f_5 x
example : tests check_edc8d98f497f_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第十六条（节选）　生态环境主管部门和有关部门及其设立的生态环境监测机构、排污单位可以委托社会生态环境监测机构开展生态环境监测服务。
主体许可行为
-/
def check_764739cdae21_16 : Rule := ⟨.may, none, some "生态环境主管部门和有关部门及其设立的生态环境监测机构、排污单位", "委托社会生态环境监测机构开展生态环境监测服务"⟩
theorem rule_764739cdae21_16 (x : Request) :
    basis check_764739cdae21_16 x = .allowed ↔ established check_764739cdae21_16 x :=
  basis_iff check_764739cdae21_16 x
example : tests check_764739cdae21_16 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第三十四条（节选）　供电企业可以运用网络通信等技术手段实行远程抄表、在线监测。
主体许可行为
-/
def check_b939f600d908_34 : Rule := ⟨.may, none, some "供电企业", "运用网络通信等技术手段实行远程抄表、在线监测"⟩
theorem rule_b939f600d908_34 (x : Request) :
    basis check_b939f600d908_34 x = .allowed ↔ established check_b939f600d908_34 x :=
  basis_iff check_b939f600d908_34 x
example : tests check_b939f600d908_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第六十三条（节选）　自然资源主管部门可以联合应急管理、生态环境、公安、市场监督管理、水务、林业、海洋等主管部门和监察机关做好矿产资源执法工作。
主体许可行为
-/
def check_06c0be1e6aae_63 : Rule := ⟨.may, none, some "自然资源主管部门", "联合应急管理、生态环境、公安、市场监督管理、水务、林业、海洋等主管部门和监察机关做好矿产资源执法工作"⟩
theorem rule_06c0be1e6aae_63 (x : Request) :
    basis check_06c0be1e6aae_63 x = .allowed ↔ established check_06c0be1e6aae_63 x :=
  basis_iff check_06c0be1e6aae_63 x
example : tests check_06c0be1e6aae_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第六十四条（节选）　对无勘查许可证、采矿许可证或者持已失效的勘查许可证、采矿许可证进行勘查、开采的，自然资源主管部门可以书面要求供电、供水企业对违法勘查、开采的施工现场及用于违法行为的机具、设备停止供电、供水。
条件许可行为
-/
def check_06c0be1e6aae_64 : Rule := ⟨.may, some "对无勘查许可证、采矿许可证或者持已失效的勘查许可证、采矿许可证进行勘查、开采的", some "自然资源主管部门", "书面要求供电、供水企业对违法勘查、开采的施工现场及用于违法行为的机具、设备停止供电、供水"⟩
theorem rule_06c0be1e6aae_64 (x : Request) :
    basis check_06c0be1e6aae_64 x = .allowed ↔ established check_06c0be1e6aae_64 x :=
  basis_iff check_06c0be1e6aae_64 x
example : tests check_06c0be1e6aae_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第八十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_06c0be1e6aae_82 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_06c0be1e6aae_82 (x : Request) :
    basis check_06c0be1e6aae_82 x = .allowed ↔ established check_06c0be1e6aae_82 x :=
  basis_iff check_06c0be1e6aae_82 x
example : tests check_06c0be1e6aae_82 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第六条（节选）　捐赠单位和个人可以按照有关规定享受税费减免优惠。
主体许可行为
-/
def check_71b23470f524_6 : Rule := ⟨.may, none, some "捐赠单位和个人", "按照有关规定享受税费减免优惠"⟩
theorem rule_71b23470f524_6 (x : Request) :
    basis check_71b23470f524_6 x = .allowed ↔ established check_71b23470f524_6 x :=
  basis_iff check_71b23470f524_6 x
example : tests check_71b23470f524_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第九条（节选）　县级以上人民政府可以结合本地实际执行更高的绿色建筑标准。
主体许可行为
-/
def check_6f95e019e52d_9 : Rule := ⟨.may, none, some "县级以上人民政府", "结合本地实际执行更高的绿色建筑标准"⟩
theorem rule_6f95e019e52d_9 (x : Request) :
    basis check_6f95e019e52d_9 x = .allowed ↔ established check_6f95e019e52d_9 x :=
  basis_iff check_6f95e019e52d_9 x
example : tests check_6f95e019e52d_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第十二条（节选）　对尚未制定有关节能的国家标准、行业标准的，省人民政府标准化主管部门可以会同节能等有关部门依法组织制定地方节能标准。
条件许可行为
-/
def check_2eb23fab9946_12 : Rule := ⟨.may, some "对尚未制定有关节能的国家标准、行业标准的", some "省人民政府标准化主管部门", "会同节能等有关部门依法组织制定地方节能标准"⟩
theorem rule_2eb23fab9946_12 (x : Request) :
    basis check_2eb23fab9946_12 x = .allowed ↔ established check_2eb23fab9946_12 x :=
  basis_iff check_2eb23fab9946_12 x
example : tests check_2eb23fab9946_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二十二条（节选）　单位和个人可以通过志愿者组织参与医疗急救志愿服务活动。
主体许可行为
-/
def check_8e86b1c274aa_22 : Rule := ⟨.may, none, some "单位和个人", "通过志愿者组织参与医疗急救志愿服务活动"⟩
theorem rule_8e86b1c274aa_22 (x : Request) :
    basis check_8e86b1c274aa_22 x = .allowed ↔ established check_8e86b1c274aa_22 x :=
  basis_iff check_8e86b1c274aa_22 x
example : tests check_8e86b1c274aa_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十八条（节选）　用人单位可以向本单位的工会或者单位所在地的地方工会或行业工会提出协商要约。
主体许可行为
-/
def check_c4ae13643224_18 : Rule := ⟨.may, none, some "用人单位", "向本单位的工会或者单位所在地的地方工会或行业工会提出协商要约"⟩
theorem rule_c4ae13643224_18 (x : Request) :
    basis check_c4ae13643224_18 x = .allowed ↔ established check_c4ae13643224_18 x :=
  basis_iff check_c4ae13643224_18 x
example : tests check_c4ae13643224_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第三十三条（节选）　合并、分立、重组后的用人单位与职工方经协商一致的，可以重新订立集体合同。
条件许可行为
-/
def check_c4ae13643224_33 : Rule := ⟨.may, some "合并、分立、重组后的用人单位与职工方经协商一致的", none, "重新订立集体合同"⟩
theorem rule_c4ae13643224_33 (x : Request) :
    basis check_c4ae13643224_33 x = .allowed ↔ established check_c4ae13643224_33 x :=
  basis_iff check_c4ae13643224_33 x
example : tests check_c4ae13643224_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十三条（节选）　协商达不成一致意见的，可以提请本地区的地方总工会进行调解。
条件许可行为
-/
def check_c4ae13643224_43 : Rule := ⟨.may, some "协商达不成一致意见的", none, "提请本地区的地方总工会进行调解"⟩
theorem rule_c4ae13643224_43 (x : Request) :
    basis check_c4ae13643224_43 x = .allowed ↔ established check_c4ae13643224_43 x :=
  basis_iff check_c4ae13643224_43 x
example : tests check_c4ae13643224_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第四十五条（节选）　逾期不改的，工会组织有权提请劳动行政部门予以处理。
条件权利行使
-/
def check_c4ae13643224_45 : Rule := ⟨.right, some "逾期不改的", some "工会组织", "提请劳动行政部门予以处理"⟩
theorem rule_c4ae13643224_45 (x : Request) :
    basis check_c4ae13643224_45 x = .entitled ↔ established check_c4ae13643224_45 x :=
  basis_iff check_c4ae13643224_45 x
example : tests check_c4ae13643224_45 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十一条（节选）　单位和个人可以按照有关规定查询、复制国际船舶登记信息记录簿中的船舶技术资料、船舶登记种类等基本信息。
主体许可行为
-/
def check_b4a055744cc3_21 : Rule := ⟨.may, none, some "单位和个人", "按照有关规定查询、复制国际船舶登记信息记录簿中的船舶技术资料、船舶登记种类等基本信息"⟩
theorem rule_b4a055744cc3_21 (x : Request) :
    basis check_b4a055744cc3_21 x = .allowed ↔ established check_b4a055744cc3_21 x :=
  basis_iff check_b4a055744cc3_21 x
example : tests check_b4a055744cc3_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四十条（节选）　在海南自由贸易港内注册的企业申请银行提供境外船舶融资担保的，可以以购买保险的方式取代保证金。
条件许可行为
-/
def check_b4a055744cc3_40 : Rule := ⟨.may, some "在海南自由贸易港内注册的企业申请银行提供境外船舶融资担保的", none, "以购买保险的方式取代保证金"⟩
theorem rule_b4a055744cc3_40 (x : Request) :
    basis check_b4a055744cc3_40 x = .allowed ↔ established check_b4a055744cc3_40 x :=
  basis_iff check_b4a055744cc3_40 x
example : tests check_b4a055744cc3_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
