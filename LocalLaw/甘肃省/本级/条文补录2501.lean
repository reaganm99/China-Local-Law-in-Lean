import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第八条（节选）　学生监护人应当依法履行监护职责，
行动合法性核对
-/
def check_a5c6ea98f137_8 : Rule := ⟨"学生监护人", .lawful, "依法", "履行监护职责"⟩
theorem rule_a5c6ea98f137_8 (e : Evidence) :
    review check_a5c6ea98f137_8 e = .met ↔ fulfilled check_a5c6ea98f137_8 e :=
  met_iff check_a5c6ea98f137_8 e
example : tests check_a5c6ea98f137_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第十八条（节选）　交通运输主管部门及其综合行政执法机构应当全面落实谁执法谁普法普法责任制，
办理程度核对
-/
def check_62c94517d1d2_18 : Rule := ⟨"交通运输主管部门及其综合行政执法机构", .quality, "全面", "落实谁执法谁普法普法责任制"⟩
theorem rule_62c94517d1d2_18 (e : Evidence) :
    review check_62c94517d1d2_18 e = .met ↔ fulfilled check_62c94517d1d2_18 e :=
  met_iff check_62c94517d1d2_18 e
example : tests check_62c94517d1d2_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dd1b95af35c8
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_98e040e8498d_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_98e040e8498d_5 (e : Evidence) :
    review check_98e040e8498d_5 e = .met ↔ fulfilled check_98e040e8498d_5 e :=
  met_iff check_98e040e8498d_5 e
example : tests check_98e040e8498d_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第十八条（节选）　省人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_12b985e4e692_18 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_12b985e4e692_18 (e : Evidence) :
    review check_12b985e4e692_18 e = .met ↔ fulfilled check_12b985e4e692_18 e :=
  met_iff check_12b985e4e692_18 e
example : tests check_12b985e4e692_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fb8cca7e6ae6
原文节选
第二十八条（节选）　省、市（州）人民政府应当按照国家有关规定优化工程建设项目（不包括特殊工程和交通、水利、能源等领域重大工程）审批流程，
行动与明示依据核对
-/
def check_b04f1925291a_28 : Rule := ⟨"省、市（州）人民政府", .reference, "按照国家有关规定", "优化工程建设项目（不包括特殊工程和交通、水利、能源等领域重大工程）审批流程"⟩
theorem rule_b04f1925291a_28 (e : Evidence) :
    review check_b04f1925291a_28 e = .met ↔ fulfilled check_b04f1925291a_28 e :=
  met_iff check_b04f1925291a_28 e
example : tests check_b04f1925291a_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第四条（节选）　会计机构、会计人员从事会计工作，应当严格执行有关法律、行政法规，
办理程度核对
-/
def check_e3ba323f7c05_4 : Rule := ⟨"会计机构、会计人员从事会计工作，", .quality, "严格", "执行有关法律、行政法规"⟩
theorem rule_e3ba323f7c05_4 (e : Evidence) :
    review check_e3ba323f7c05_4 e = .met ↔ fulfilled check_e3ba323f7c05_4 e :=
  met_iff check_e3ba323f7c05_4 e
example : tests check_e3ba323f7c05_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十一条（节选）　制定地方性法规应当充分发挥人大代表主体作用，
办理程度核对
-/
def check_cd1a8c50214a_11 : Rule := ⟨"制定地方性法规", .quality, "充分", "发挥人大代表主体作用"⟩
theorem rule_cd1a8c50214a_11 (e : Evidence) :
    review check_cd1a8c50214a_11 e = .met ↔ fulfilled check_cd1a8c50214a_11 e :=
  met_iff check_cd1a8c50214a_11 e
example : tests check_cd1a8c50214a_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第七十条（节选）　县（市、区）人民政府应当认真履行本行政区域农村公路管理的主体责任，
办理程度核对
-/
def check_85b302223cfa_70 : Rule := ⟨"县（市、区）人民政府", .quality, "认真", "履行本行政区域农村公路管理的主体责任"⟩
theorem rule_85b302223cfa_70 (e : Evidence) :
    review check_85b302223cfa_70 e = .met ↔ fulfilled check_85b302223cfa_70 e :=
  met_iff check_85b302223cfa_70 e
example : tests check_85b302223cfa_70 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第十五条（节选）　有关科技行政主管部门在科技计划项目组织管理中，应当充分发挥企业、高等院校和科研机构的攻关作用，
办理程度核对
-/
def check_32685eeb93e6_15 : Rule := ⟨"有关科技行政主管部门在科技计划项目组织管理中，", .quality, "充分", "发挥企业、高等院校和科研机构的攻关作用"⟩
theorem rule_32685eeb93e6_15 (e : Evidence) :
    review check_32685eeb93e6_15 e = .met ↔ fulfilled check_32685eeb93e6_15 e :=
  met_iff check_32685eeb93e6_15 e
example : tests check_32685eeb93e6_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十条（节选）　妇女联合会应当依法履行反家庭暴力职责，
行动合法性核对
-/
def check_861fa29a8974_10 : Rule := ⟨"妇女联合会", .lawful, "依法", "履行反家庭暴力职责"⟩
theorem rule_861fa29a8974_10 (e : Evidence) :
    review check_861fa29a8974_10 e = .met ↔ fulfilled check_861fa29a8974_10 e :=
  met_iff check_861fa29a8974_10 e
example : tests check_861fa29a8974_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会应当充分利用维权服务热线、基层维权站点、网络媒体等公共服务平台，
办理程度核对
-/
def check_861fa29a8974_17 : Rule := ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会", .quality, "充分", "利用维权服务热线、基层维权站点、网络媒体等公共服务平台"⟩
theorem rule_861fa29a8974_17 (e : Evidence) :
    review check_861fa29a8974_17 e = .met ↔ fulfilled check_861fa29a8974_17 e :=
  met_iff check_861fa29a8974_17 e
example : tests check_861fa29a8974_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第八条（节选）　餐饮行业商会、协会应当依法履行反餐饮浪费的责任，
行动合法性核对
-/
def check_6576b4bf35c6_8 : Rule := ⟨"餐饮行业商会、协会", .lawful, "依法", "履行反餐饮浪费的责任"⟩
theorem rule_6576b4bf35c6_8 (e : Evidence) :
    review check_6576b4bf35c6_8 e = .met ↔ fulfilled check_6576b4bf35c6_8 e :=
  met_iff check_6576b4bf35c6_8 e
example : tests check_6576b4bf35c6_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第十四条（节选）　机关、国有企业事业单位、人民团体应当严格执行相关公务活动用餐管理规定，
办理程度核对
-/
def check_6576b4bf35c6_14 : Rule := ⟨"机关、国有企业事业单位、人民团体", .quality, "严格", "执行相关公务活动用餐管理规定"⟩
theorem rule_6576b4bf35c6_14 (e : Evidence) :
    review check_6576b4bf35c6_14 e = .met ↔ fulfilled check_6576b4bf35c6_14 e :=
  met_iff check_6576b4bf35c6_14 e
example : tests check_6576b4bf35c6_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十条（节选）　起草单位应当提前做好法规起草的初步研究和准备工作，
行动时效性核对
-/
def check_32091514bb1a_30 : Rule := ⟨"起草单位", .timing, "提前", "做好法规起草的初步研究和准备工作"⟩
theorem rule_32091514bb1a_30 (e : Evidence) :
    review check_32091514bb1a_30 e = .met ↔ fulfilled check_32091514bb1a_30 e :=
  met_iff check_32091514bb1a_30 e
example : tests check_32091514bb1a_30 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第五条（节选）　房地产开发应当严格执行城市规划，
办理程度核对
-/
def check_bd49e22160c2_5 : Rule := ⟨"房地产开发", .quality, "严格", "执行城市规划"⟩
theorem rule_bd49e22160c2_5 (e : Evidence) :
    review check_bd49e22160c2_5 e = .met ↔ fulfilled check_bd49e22160c2_5 e :=
  met_iff check_bd49e22160c2_5 e
example : tests check_bd49e22160c2_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第三十二条（节选）　对经济困难的家庭应当优先落实教育资助政策。
行动优先性核对
-/
def check_17d1838a5481_32 : Rule := ⟨"对经济困难的家庭", .priority, "优先", "落实教育资助政策"⟩
theorem rule_17d1838a5481_32 (e : Evidence) :
    review check_17d1838a5481_32 e = .met ↔ fulfilled check_17d1838a5481_32 e :=
  met_iff check_17d1838a5481_32 e
example : tests check_17d1838a5481_32 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第二十条（节选）　各级人民政府和有关部门在突发事件应对工作中，应当依法给予孕期、产期、哺乳期妇女和婴幼儿特殊、优先保护。
行动合法性核对
-/
def check_572ccde5d809_20 : Rule := ⟨"各级人民政府和有关部门在突发事件应对工作中，", .lawful, "依法", "给予孕期、产期、哺乳期妇女和婴幼儿特殊、优先保护"⟩
theorem rule_572ccde5d809_20 (e : Evidence) :
    review check_572ccde5d809_20 e = .met ↔ fulfilled check_572ccde5d809_20 e :=
  met_iff check_572ccde5d809_20 e
example : tests check_572ccde5d809_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十五条（节选）　宗教团体、宗教院校、宗教活动场所应当依法办理税务登记。
行动合法性核对
-/
def check_4bc68c1b298e_75 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .lawful, "依法", "办理税务登记"⟩
theorem rule_4bc68c1b298e_75 (e : Evidence) :
    review check_4bc68c1b298e_75 e = .met ↔ fulfilled check_4bc68c1b298e_75 e :=
  met_iff check_4bc68c1b298e_75 e
example : tests check_4bc68c1b298e_75 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第六条（节选）　各级国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织应当依法履行保护归侨、侨眷合法权益的义务。
行动合法性核对
-/
def check_0bada2df6129_6 : Rule := ⟨"各级国家机关、社会团体、企业事业单位、村（居）民委员会和其他组织", .lawful, "依法", "履行保护归侨、侨眷合法权益的义务"⟩
theorem rule_0bada2df6129_6 (e : Evidence) :
    review check_0bada2df6129_6 e = .met ↔ fulfilled check_0bada2df6129_6 e :=
  met_iff check_0bada2df6129_6 e
example : tests check_0bada2df6129_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十三条（节选）　省财政、税收行政部门应当全面落实国家和省上对民族自治地方财政税收优惠政策。
办理程度核对
-/
def check_7db03e26753f_13 : Rule := ⟨"省财政、税收行政部门", .quality, "全面", "落实国家和省上对民族自治地方财政税收优惠政策"⟩
theorem rule_7db03e26753f_13 (e : Evidence) :
    review check_7db03e26753f_13 e = .met ↔ fulfilled check_7db03e26753f_13 e :=
  met_iff check_7db03e26753f_13 e
example : tests check_7db03e26753f_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十六条（节选）　对民族自治地方的五保户、残疾人等应当优先给予社会救助和保障。
行动优先性核对
-/
def check_7db03e26753f_36 : Rule := ⟨"对民族自治地方的五保户、残疾人等", .priority, "优先", "给予社会救助和保障"⟩
theorem rule_7db03e26753f_36 (e : Evidence) :
    review check_7db03e26753f_36 e = .met ↔ fulfilled check_7db03e26753f_36 e :=
  met_iff check_7db03e26753f_36 e
example : tests check_7db03e26753f_36 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十四条（节选）　水资源严重不足、生态恶化的地区，应当严格控制兴建耗水量大的建设项目。
办理程度核对
-/
def check_0c3c655e3f95_14 : Rule := ⟨"水资源严重不足、生态恶化的地区，", .quality, "严格", "控制兴建耗水量大的建设项目"⟩
theorem rule_0c3c655e3f95_14 (e : Evidence) :
    review check_0c3c655e3f95_14 e = .met ↔ fulfilled check_0c3c655e3f95_14 e :=
  met_iff check_0c3c655e3f95_14 e
example : tests check_0c3c655e3f95_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十二条（节选）　开发、利用水资源，应当优先满足城乡居民生活用水，
行动优先性核对
-/
def check_0c3c655e3f95_32 : Rule := ⟨"开发、利用水资源，", .priority, "优先", "满足城乡居民生活用水"⟩
theorem rule_0c3c655e3f95_32 (e : Evidence) :
    review check_0c3c655e3f95_32 e = .met ↔ fulfilled check_0c3c655e3f95_32 e :=
  met_iff check_0c3c655e3f95_32 e
example : tests check_0c3c655e3f95_32 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十三条（节选）　工业用水应当严格执行用水定额，
办理程度核对
-/
def check_0c3c655e3f95_43 : Rule := ⟨"工业用水", .quality, "严格", "执行用水定额"⟩
theorem rule_0c3c655e3f95_43 (e : Evidence) :
    review check_0c3c655e3f95_43 e = .met ↔ fulfilled check_0c3c655e3f95_43 e :=
  met_iff check_0c3c655e3f95_43 e
example : tests check_0c3c655e3f95_43 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十九条（节选）　城市园林绿化、环境卫生、建筑施工等用水，应当优先利用再生水，
行动优先性核对
-/
def check_0c3c655e3f95_49 : Rule := ⟨"城市园林绿化、环境卫生、建筑施工等用水，", .priority, "优先", "利用再生水"⟩
theorem rule_0c3c655e3f95_49 (e : Evidence) :
    review check_0c3c655e3f95_49 e = .met ↔ fulfilled check_0c3c655e3f95_49 e :=
  met_iff check_0c3c655e3f95_49 e
example : tests check_0c3c655e3f95_49 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第五条（节选）　县级以上人民政府承担渔业行政执法职能的机构，应当依法履行监督、检查和行政处罚职责。
行动合法性核对
-/
def check_390c586843c6_5 : Rule := ⟨"县级以上人民政府承担渔业行政执法职能的机构，", .lawful, "依法", "履行监督、检查和行政处罚职责"⟩
theorem rule_390c586843c6_5 (e : Evidence) :
    review check_390c586843c6_5 e = .met ↔ fulfilled check_390c586843c6_5 e :=
  met_iff check_390c586843c6_5 e
example : tests check_390c586843c6_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第十条（节选）　审计机关、财政部门应当依法对就业专项资金的管理和使用情况进行监督检查。
行动合法性核对
-/
def check_dfe0c77d9a1e_10 : Rule := ⟨"审计机关、财政部门", .lawful, "依法", "对就业专项资金的管理和使用情况进行监督检查"⟩
theorem rule_dfe0c77d9a1e_10 (e : Evidence) :
    review check_dfe0c77d9a1e_10 e = .met ↔ fulfilled check_dfe0c77d9a1e_10 e :=
  met_iff check_dfe0c77d9a1e_10 e
example : tests check_dfe0c77d9a1e_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第十三条（节选）　机关、团体、企业事业单位以及其他组织，应当积极开展平安建设宣传教育。
办理程度核对
-/
def check_977271dc10d2_13 : Rule := ⟨"机关、团体、企业事业单位以及其他组织，", .quality, "积极", "开展平安建设宣传教育"⟩
theorem rule_977271dc10d2_13 (e : Evidence) :
    review check_977271dc10d2_13 e = .met ↔ fulfilled check_977271dc10d2_13 e :=
  met_iff check_977271dc10d2_13 e
example : tests check_977271dc10d2_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第十三条（节选）　列入国家级和省级循环经济试点示范的城市、园区、企业，应当按照试点要求编制循环经济发展规划。
行动与明示依据核对
-/
def check_4a43c0af6082_13 : Rule := ⟨"列入国家级和省级循环经济试点示范的城市、园区、企业，", .reference, "按照试点要求", "编制循环经济发展规划"⟩
theorem rule_4a43c0af6082_13 (e : Evidence) :
    review check_4a43c0af6082_13 e = .met ↔ fulfilled check_4a43c0af6082_13 e :=
  met_iff check_4a43c0af6082_13 e
example : tests check_4a43c0af6082_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10b375f429f0
原文节选
第四十一条（节选）　数据处理者是数据安全责任主体，同时存在多个数据处理者的，各数据处理者应当依法承担相应的安全责任。
行动合法性核对
-/
def check_178da1c14f8d_41 : Rule := ⟨"数据处理者是数据安全责任主体，同时存在多个数据处理者的，各数据处理者", .lawful, "依法", "承担相应的安全责任"⟩
theorem rule_178da1c14f8d_41 (e : Evidence) :
    review check_178da1c14f8d_41 e = .met ↔ fulfilled check_178da1c14f8d_41 e :=
  met_iff check_178da1c14f8d_41 e
example : tests check_178da1c14f8d_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第七条（节选）　县级以上人民政府相关部门，应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_7b990d1ddba2_7 : Rule := ⟨"县级以上人民政府相关部门，", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_7b990d1ddba2_7 (e : Evidence) :
    review check_7b990d1ddba2_7 e = .met ↔ fulfilled check_7b990d1ddba2_7 e :=
  met_iff check_7b990d1ddba2_7 e
example : tests check_7b990d1ddba2_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03c1dbfc333c9
原文节选
第二十三条（节选）　机场、车站、码头等应当规范设置购票区、等候区、出入通道，
办理程度核对
-/
def check_7b990d1ddba2_23 : Rule := ⟨"机场、车站、码头等", .quality, "规范", "设置购票区、等候区、出入通道"⟩
theorem rule_7b990d1ddba2_23 (e : Evidence) :
    review check_7b990d1ddba2_23 e = .met ↔ fulfilled check_7b990d1ddba2_23 e :=
  met_iff check_7b990d1ddba2_23 e
example : tests check_7b990d1ddba2_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第十一条（节选）　县级以上人民政府编制国土空间规划、城乡规划，应当充分考虑相关旅游项目、设施的空间布局和建设用地要求。
办理程度核对
-/
def check_00a1e21648f1_11 : Rule := ⟨"县级以上人民政府编制国土空间规划、城乡规划，", .quality, "充分", "考虑相关旅游项目、设施的空间布局和建设用地要求"⟩
theorem rule_00a1e21648f1_11 (e : Evidence) :
    review check_00a1e21648f1_11 e = .met ↔ fulfilled check_00a1e21648f1_11 e :=
  met_iff check_00a1e21648f1_11 e
example : tests check_00a1e21648f1_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十二条（节选）　旅行社应当按照规定缴纳旅游服务质量保证金，
行动与明示依据核对
-/
def check_00a1e21648f1_32 : Rule := ⟨"旅行社", .reference, "按照规定", "缴纳旅游服务质量保证金"⟩
theorem rule_00a1e21648f1_32 (e : Evidence) :
    review check_00a1e21648f1_32 e = .met ↔ fulfilled check_00a1e21648f1_32 e :=
  met_iff check_00a1e21648f1_32 e
example : tests check_00a1e21648f1_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第三十四条（节选）　县级以上人民政府标准化行政主管部门、有关行政主管部门应当依照法定职责加强对标准的制定进行指导和监督，
行动与明示依据核对
-/
def check_b3cc62ac21d0_34 : Rule := ⟨"县级以上人民政府标准化行政主管部门、有关行政主管部门", .reference, "依照法定职责", "加强对标准的制定进行指导和监督"⟩
theorem rule_b3cc62ac21d0_34 (e : Evidence) :
    review check_b3cc62ac21d0_34 e = .met ↔ fulfilled check_b3cc62ac21d0_34 e :=
  met_iff check_b3cc62ac21d0_34 e
example : tests check_b3cc62ac21d0_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十一条（节选）　机关、团体、企业事业单位和其他组织应当积极推进电子档案管理信息系统建设，
办理程度核对
-/
def check_bc9a48e43f00_41 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .quality, "积极", "推进电子档案管理信息系统建设"⟩
theorem rule_bc9a48e43f00_41 (e : Evidence) :
    review check_bc9a48e43f00_41 e = .met ↔ fulfilled check_bc9a48e43f00_41 e :=
  met_iff check_bc9a48e43f00_41 e
example : tests check_bc9a48e43f00_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十八条（节选）　县级以上人民政府应当科学开展国土绿化行动，
办理程度核对
-/
def check_bf5fd5d5fa35_18 : Rule := ⟨"县级以上人民政府", .quality, "科学", "开展国土绿化行动"⟩
theorem rule_bf5fd5d5fa35_18 (e : Evidence) :
    review check_bf5fd5d5fa35_18 e = .met ↔ fulfilled check_bf5fd5d5fa35_18 e :=
  met_iff check_bf5fd5d5fa35_18 e
example : tests check_bf5fd5d5fa35_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十六条（节选）　已建成的码头应当逐步实施岸基供电设施改造。
办理程度核对
-/
def check_644bd831af48_16 : Rule := ⟨"已建成的码头", .quality, "逐步", "实施岸基供电设施改造"⟩
theorem rule_644bd831af48_16 (e : Evidence) :
    review check_644bd831af48_16 e = .met ↔ fulfilled check_644bd831af48_16 e :=
  met_iff check_644bd831af48_16 e
example : tests check_644bd831af48_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf94661462b19
原文节选
第二十九条（节选）　有适宜测绘成果的，应当充分利用已有的测绘成果，
办理程度核对
-/
def check_7426b1d4b6c0_29 : Rule := ⟨"有适宜测绘成果的，", .quality, "充分", "利用已有的测绘成果"⟩
theorem rule_7426b1d4b6c0_29 (e : Evidence) :
    review check_7426b1d4b6c0_29 e = .met ↔ fulfilled check_7426b1d4b6c0_29 e :=
  met_iff check_7426b1d4b6c0_29 e
example : tests check_7426b1d4b6c0_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十五条（节选）　消防救援机构统一组织和指挥火灾现场扑救，应当优先保障遇险人员的生命安全。
行动优先性核对
-/
def check_94c68ecf1065_65 : Rule := ⟨"消防救援机构统一组织和指挥火灾现场扑救，", .priority, "优先", "保障遇险人员的生命安全"⟩
theorem rule_94c68ecf1065_65 (e : Evidence) :
    review check_94c68ecf1065_65 e = .met ↔ fulfilled check_94c68ecf1065_65 e :=
  met_iff check_94c68ecf1065_65 e
example : tests check_94c68ecf1065_65 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第四十八条（节选）　燃气经营者应当依法加强燃气安全生产管理，
行动合法性核对
-/
def check_35cd305b4b5f_48 : Rule := ⟨"燃气经营者", .lawful, "依法", "加强燃气安全生产管理"⟩
theorem rule_35cd305b4b5f_48 (e : Evidence) :
    review check_35cd305b4b5f_48 e = .met ↔ fulfilled check_35cd305b4b5f_48 e :=
  met_iff check_35cd305b4b5f_48 e
example : tests check_35cd305b4b5f_48 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第二十七条（节选）　涉水产品生产者应当依法办理卫生许可。
行动合法性核对
-/
def check_793aa82f8cb6_27 : Rule := ⟨"涉水产品生产者", .lawful, "依法", "办理卫生许可"⟩
theorem rule_793aa82f8cb6_27 (e : Evidence) :
    review check_793aa82f8cb6_27 e = .met ↔ fulfilled check_793aa82f8cb6_27 e :=
  met_iff check_793aa82f8cb6_27 e
example : tests check_793aa82f8cb6_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第四十条（节选）　展会主办方和承办方，应当依法维护知识产权权利人的合法权益，
行动合法性核对
-/
def check_564b468649c5_40 : Rule := ⟨"展会主办方和承办方，", .lawful, "依法", "维护知识产权权利人的合法权益"⟩
theorem rule_564b468649c5_40 (e : Evidence) :
    review check_564b468649c5_40 e = .met ↔ fulfilled check_564b468649c5_40 e :=
  met_iff check_564b468649c5_40 e
example : tests check_564b468649c5_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十条（节选）　党史研究机构、档案部门、党校（行政学院）、高等院校以及社会科学研究机构应当积极开展红色资源理论研究，
办理程度核对
-/
def check_746700117999_30 : Rule := ⟨"党史研究机构、档案部门、党校（行政学院）、高等院校以及社会科学研究机构", .quality, "积极", "开展红色资源理论研究"⟩
theorem rule_746700117999_30 (e : Evidence) :
    review check_746700117999_30 e = .met ↔ fulfilled check_746700117999_30 e :=
  met_iff check_746700117999_30 e
example : tests check_746700117999_30 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十三条（节选）　老年人配偶应当依法履行相互扶养的义务。
行动合法性核对
-/
def check_7f384622ee36_13 : Rule := ⟨"老年人配偶", .lawful, "依法", "履行相互扶养的义务"⟩
theorem rule_7f384622ee36_13 (e : Evidence) :
    review check_7f384622ee36_13 e = .met ↔ fulfilled check_7f384622ee36_13 e :=
  met_iff check_7f384622ee36_13 e
example : tests check_7f384622ee36_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第三十三条（节选）　矿藏开采和工程建设应当依法进行建设项目生态环境影响评价。
行动合法性核对
-/
def check_5b8b8f54d7cc_33 : Rule := ⟨"矿藏开采和工程建设", .lawful, "依法", "进行建设项目生态环境影响评价"⟩
theorem rule_5b8b8f54d7cc_33 (e : Evidence) :
    review check_5b8b8f54d7cc_33 e = .met ↔ fulfilled check_5b8b8f54d7cc_33 e :=
  met_iff check_5b8b8f54d7cc_33 e
example : tests check_5b8b8f54d7cc_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十条（节选）　计量认证合格证书期满，应当按照规定申请办理有关手续。
行动与明示依据核对
-/
def check_93924bd2c634_10 : Rule := ⟨"计量认证合格证书期满，", .reference, "按照规定", "申请办理有关手续"⟩
theorem rule_93924bd2c634_10 (e : Evidence) :
    review check_93924bd2c634_10 e = .met ↔ fulfilled check_93924bd2c634_10 e :=
  met_iff check_93924bd2c634_10 e
example : tests check_93924bd2c634_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fd03f74f1d
原文节选
第六条（节选）　各级人民政府及其有关部门编制和实施国土空间规划和相关规划，应当充分考虑电磁辐射设施产生的电磁辐射对周边环境的影响，
办理程度核对
-/
def check_45366ff3a45e_6 : Rule := ⟨"各级人民政府及其有关部门编制和实施国土空间规划和相关规划，", .quality, "充分", "考虑电磁辐射设施产生的电磁辐射对周边环境的影响"⟩
theorem rule_45366ff3a45e_6 (e : Evidence) :
    review check_45366ff3a45e_6 e = .met ↔ fulfilled check_45366ff3a45e_6 e :=
  met_iff check_45366ff3a45e_6 e
example : tests check_45366ff3a45e_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181809e38220180a68655fe1570
原文节选
第五十七条（节选）　交通运输主管部门及其综合行政执法机构应当依法对道路运输及相关业务经营活动进行监督检查，
行动合法性核对
-/
def check_1e792596ecdc_57 : Rule := ⟨"交通运输主管部门及其综合行政执法机构", .lawful, "依法", "对道路运输及相关业务经营活动进行监督检查"⟩
theorem rule_1e792596ecdc_57 (e : Evidence) :
    review check_1e792596ecdc_57 e = .met ↔ fulfilled check_1e792596ecdc_57 e :=
  met_iff check_1e792596ecdc_57 e
example : tests check_1e792596ecdc_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第二十二条（节选）　邮政企业、快递企业应当按照节能、高效、绿色环保的原则进行生产场所设计建设和设备购置使用，
行动与明示依据核对
-/
def check_8bdce6e75612_22 : Rule := ⟨"邮政企业、快递企业", .reference, "按照节能、高效、绿色环保的原则", "进行生产场所设计建设和设备购置使用"⟩
theorem rule_8bdce6e75612_22 (e : Evidence) :
    review check_8bdce6e75612_22 e = .met ↔ fulfilled check_8bdce6e75612_22 e :=
  met_iff check_8bdce6e75612_22 e
example : tests check_8bdce6e75612_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第三十二条（节选）　学校、幼儿园、医院、养老机构、儿童福利机构、应急指挥中心、应急避难场所、广播电视等建筑，应当按照不低于重点设防类的要求采取抗震设防措施。
行动与明示依据核对
-/
def check_6f8d478bc6cb_32 : Rule := ⟨"学校、幼儿园、医院、养老机构、儿童福利机构、应急指挥中心、应急避难场所、广播电视等建筑，", .reference, "按照不低于重点设防类的要求", "采取抗震设防措施"⟩
theorem rule_6f8d478bc6cb_32 (e : Evidence) :
    review check_6f8d478bc6cb_32 e = .met ↔ fulfilled check_6f8d478bc6cb_32 e :=
  met_iff check_6f8d478bc6cb_32 e
example : tests check_6f8d478bc6cb_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第二十五条（节选）　对风景名胜区内的河溪、湖泊应当按风景名胜区规划要求进行保护，
行动与明示依据核对
-/
def check_32153ea0e1b6_25 : Rule := ⟨"对风景名胜区内的河溪、湖泊", .reference, "按风景名胜区规划要求", "进行保护"⟩
theorem rule_32153ea0e1b6_25 (e : Evidence) :
    review check_32153ea0e1b6_25 e = .met ↔ fulfilled check_32153ea0e1b6_25 e :=
  met_iff check_32153ea0e1b6_25 e
example : tests check_32153ea0e1b6_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第八十条（节选）　黄河流域县级以上人民政府应当依法推进黄河国家文化公园建设，
行动合法性核对
-/
def check_480693c61ae8_80 : Rule := ⟨"黄河流域县级以上人民政府", .lawful, "依法", "推进黄河国家文化公园建设"⟩
theorem rule_480693c61ae8_80 (e : Evidence) :
    review check_480693c61ae8_80 e = .met ↔ fulfilled check_480693c61ae8_80 e :=
  met_iff check_480693c61ae8_80 e
example : tests check_480693c61ae8_80 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
