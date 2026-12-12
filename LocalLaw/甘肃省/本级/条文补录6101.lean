import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十条（节选）　本条例对敦煌莫高窟保护的对象包括：（一）敦煌莫高窟保护范围内的石窟建筑、窟前木构建筑、窟前寺院遗址、古塔；（二）敦煌莫高窟洞窟内壁画、塑像以及构成洞窟整体的其它部分；
列举前两项归类核对
-/
def check_5c4892e7d977_10 : Rule :=
  ⟨"本条例对敦煌莫高窟保护的对象包括", .member, "敦煌莫高窟保护范围内的石窟建筑、窟前木构建筑、窟前寺院遗址、古塔", "敦煌莫高窟洞窟内壁画、塑像以及构成洞窟整体的其它部分"⟩
theorem rule_5c4892e7d977_10 (e : Evidence) (i : Position) :
    review check_5c4892e7d977_10 e i = .listed ↔
    e.applies check_5c4892e7d977_10 i (words check_5c4892e7d977_10 i) = .yes ∧
    e.fact check_5c4892e7d977_10 i (words check_5c4892e7d977_10 i) = .yes :=
  positive_iff check_5c4892e7d977_10 e i
example : tests check_5c4892e7d977_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第三十七条（节选）　农村扶贫资金包括：（一）中央和地方财政专项扶贫资金；（二）行业扶贫资金；
列举前两项归类核对
-/
def check_d2f1038df957_37 : Rule :=
  ⟨"农村扶贫资金包括", .member, "中央和地方财政专项扶贫资金", "行业扶贫资金"⟩
theorem rule_d2f1038df957_37 (e : Evidence) (i : Position) :
    review check_d2f1038df957_37 e i = .listed ↔
    e.applies check_d2f1038df957_37 i (words check_d2f1038df957_37 i) = .yes ∧
    e.fact check_d2f1038df957_37 i (words check_d2f1038df957_37 i) = .yes :=
  positive_iff check_d2f1038df957_37 e i
example : tests check_d2f1038df957_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fd75a4675
原文节选
第四十二条（节选）　县级以上人民政府及其有关部门应当将下列农村扶贫开发事项向社会公开：（一）扶贫开发政策；（二）扶贫规划及年度扶贫工作方案；
列举前两项分别核对
-/
def check_d2f1038df957_42 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当将下列农村扶贫开发事项向社会公开", .must, "扶贫开发政策", "扶贫规划及年度扶贫工作方案"⟩
theorem rule_d2f1038df957_42 (e : Evidence) (i : Position) :
    review check_d2f1038df957_42 e i = .fulfilled ↔
    e.applies check_d2f1038df957_42 i (words check_d2f1038df957_42 i) = .yes ∧
    e.fact check_d2f1038df957_42 i (words check_d2f1038df957_42 i) = .yes :=
  positive_iff check_d2f1038df957_42 e i
example : tests check_d2f1038df957_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第四条（节选）　日常工作由其办事机构承办，具体职责是：（一）宣传、贯彻实施厂务公开的法律法规和政策；（二）协调、检查、督促开展厂务公开工作；
列举前两项归类核对
-/
def check_f0ab8200a442_4 : Rule :=
  ⟨"日常工作由其办事机构承办，具体职责是", .member, "宣传、贯彻实施厂务公开的法律法规和政策", "协调、检查、督促开展厂务公开工作"⟩
theorem rule_f0ab8200a442_4 (e : Evidence) (i : Position) :
    review check_f0ab8200a442_4 e i = .listed ↔
    e.applies check_f0ab8200a442_4 i (words check_f0ab8200a442_4 i) = .yes ∧
    e.fact check_f0ab8200a442_4 i (words check_f0ab8200a442_4 i) = .yes :=
  positive_iff check_f0ab8200a442_4 e i
example : tests check_f0ab8200a442_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第三条（节选）　本条例所称家庭暴力，是指家庭成员之间实施的身体暴力、精神暴力、性暴力、经济控制等侵害行为，主要包括：（一）殴打、捆绑、冻饿、残害、限制人身自由等侵害行为；（二）跟踪、骚扰、侮辱、经常性谩骂、威胁、恐吓、诽谤、散布隐私等精神侵害行为；
列举前两项归类核对
-/
def check_861fa29a8974_3 : Rule :=
  ⟨"本条例所称家庭暴力，是指家庭成员之间实施的身体暴力、精神暴力、性暴力、经济控制等侵害行为，主要包括", .member, "殴打、捆绑、冻饿、残害、限制人身自由等侵害行为", "跟踪、骚扰、侮辱、经常性谩骂、威胁、恐吓、诽谤、散布隐私等精神侵害行为"⟩
theorem rule_861fa29a8974_3 (e : Evidence) (i : Position) :
    review check_861fa29a8974_3 e i = .listed ↔
    e.applies check_861fa29a8974_3 i (words check_861fa29a8974_3 i) = .yes ∧
    e.fact check_861fa29a8974_3 i (words check_861fa29a8974_3 i) = .yes :=
  positive_iff check_861fa29a8974_3 e i
example : tests check_861fa29a8974_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会监督审计查出问题整改工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f837d72fb
原文节选
第九条（节选）　重点包括下列内容：（一）上一年度本级预算执行和其他财政收支审计查出问题的整改情况；（二）已经形成结论的相关责任人的处理情况；
列举前两项归类核对
-/
def check_703e67c27460_9 : Rule :=
  ⟨"重点包括下列内容", .member, "上一年度本级预算执行和其他财政收支审计查出问题的整改情况", "已经形成结论的相关责任人的处理情况"⟩
theorem rule_703e67c27460_9 (e : Evidence) (i : Position) :
    review check_703e67c27460_9 e i = .listed ↔
    e.applies check_703e67c27460_9 i (words check_703e67c27460_9 i) = .yes ∧
    e.fact check_703e67c27460_9 i (words check_703e67c27460_9 i) = .yes :=
  positive_iff check_703e67c27460_9 e i
example : tests check_703e67c27460_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第二十三条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央重大决策部署和国家重大改革方向；（二）是否超越法定权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_d8449a05defa_23 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央重大决策部署和国家重大改革方向", "是否超越法定权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_d8449a05defa_23 (e : Evidence) (i : Position) :
    review check_d8449a05defa_23 e i = .fulfilled ↔
    e.applies check_d8449a05defa_23 i (words check_d8449a05defa_23 i) = .yes ∧
    e.fact check_d8449a05defa_23 i (words check_d8449a05defa_23 i) = .yes :=
  positive_iff check_d8449a05defa_23 e i
example : tests check_d8449a05defa_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9151539c1
原文节选
第五条（节选）　县级以上人民政府语言文字工作部门负责本行政区域内国家通用语言文字工作,其主要职责是：（一）组织实施国家通用语言文字有关法律法规；（二）制定本行政区域内国家通用语言文字工作规划；
列举前两项归类核对
-/
def check_539e7d7ce588_5 : Rule :=
  ⟨"县级以上人民政府语言文字工作部门负责本行政区域内国家通用语言文字工作,其主要职责是", .member, "组织实施国家通用语言文字有关法律法规", "制定本行政区域内国家通用语言文字工作规划"⟩
theorem rule_539e7d7ce588_5 (e : Evidence) (i : Position) :
    review check_539e7d7ce588_5 e i = .listed ↔
    e.applies check_539e7d7ce588_5 i (words check_539e7d7ce588_5 i) = .yes ∧
    e.fact check_539e7d7ce588_5 i (words check_539e7d7ce588_5 i) = .yes :=
  positive_iff check_539e7d7ce588_5 e i
example : tests check_539e7d7ce588_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十九条（节选）　立法项目库来源包括：（一）省人民代表大会代表和常务委员会组成人员提出的议案、建议；（二）有权提出地方性法规案的机关提出的立法建议项目；
列举前两项归类核对
-/
def check_32091514bb1a_19 : Rule :=
  ⟨"立法项目库来源包括", .member, "省人民代表大会代表和常务委员会组成人员提出的议案、建议", "有权提出地方性法规案的机关提出的立法建议项目"⟩
theorem rule_32091514bb1a_19 (e : Evidence) (i : Position) :
    review check_32091514bb1a_19 e i = .listed ↔
    e.applies check_32091514bb1a_19 i (words check_32091514bb1a_19 i) = .yes ∧
    e.fact check_32091514bb1a_19 i (words check_32091514bb1a_19 i) = .yes :=
  positive_iff check_32091514bb1a_19 e i
example : tests check_32091514bb1a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十六条（节选）　起草法规草案的部门，应当提供必要的立法参考资料，主要包括：（一）法规案所依据的上位法文本；（二）与法规案有关的上位法规定；
列举前两项归类核对
-/
def check_32091514bb1a_36 : Rule :=
  ⟨"起草法规草案的部门，应当提供必要的立法参考资料，主要包括", .member, "法规案所依据的上位法文本", "与法规案有关的上位法规定"⟩
theorem rule_32091514bb1a_36 (e : Evidence) (i : Position) :
    review check_32091514bb1a_36 e i = .listed ↔
    e.applies check_32091514bb1a_36 i (words check_32091514bb1a_36 i) = .yes ∧
    e.fact check_32091514bb1a_36 i (words check_32091514bb1a_36 i) = .yes :=
  positive_iff check_32091514bb1a_36 e i
example : tests check_32091514bb1a_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第六十四条（节选）　评估报告包括以下内容：（一）地方性法规实施的基本情况；（二）地方性法规对经济、社会、环境等产生的影响；
列举前两项归类核对
-/
def check_32091514bb1a_64 : Rule :=
  ⟨"评估报告包括以下内容", .member, "地方性法规实施的基本情况", "地方性法规对经济、社会、环境等产生的影响"⟩
theorem rule_32091514bb1a_64 (e : Evidence) (i : Position) :
    review check_32091514bb1a_64 e i = .listed ↔
    e.applies check_32091514bb1a_64 i (words check_32091514bb1a_64 i) = .yes ∧
    e.fact check_32091514bb1a_64 i (words check_32091514bb1a_64 i) = .yes :=
  positive_iff check_32091514bb1a_64 e i
example : tests check_32091514bb1a_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第八条（节选）　见义勇为基金的主要来源包括：（一）财政预算拨款；（二）募捐和捐赠收入；
列举前两项归类核对
-/
def check_17d1838a5481_8 : Rule :=
  ⟨"见义勇为基金的主要来源包括", .member, "财政预算拨款", "募捐和捐赠收入"⟩
theorem rule_17d1838a5481_8 (e : Evidence) (i : Position) :
    review check_17d1838a5481_8 e i = .listed ↔
    e.applies check_17d1838a5481_8 i (words check_17d1838a5481_8 i) = .yes ∧
    e.fact check_17d1838a5481_8 i (words check_17d1838a5481_8 i) = .yes :=
  positive_iff check_17d1838a5481_8 e i
example : tests check_17d1838a5481_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第九条（节选）　见义勇为基金的支出范围包括：（一）见义勇为人员的表彰奖励；（二）见义勇为牺牲人员的抚恤；
列举前两项归类核对
-/
def check_17d1838a5481_9 : Rule :=
  ⟨"见义勇为基金的支出范围包括", .member, "见义勇为人员的表彰奖励", "见义勇为牺牲人员的抚恤"⟩
theorem rule_17d1838a5481_9 (e : Evidence) (i : Position) :
    review check_17d1838a5481_9 e i = .listed ↔
    e.applies check_17d1838a5481_9 i (words check_17d1838a5481_9 i) = .yes ∧
    e.fact check_17d1838a5481_9 i (words check_17d1838a5481_9 i) = .yes :=
  positive_iff check_17d1838a5481_9 e i
example : tests check_17d1838a5481_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十五条（节选）　申请举行大型宗教活动，应当提交下列材料：（一）申请书，内容包括活动的目的、内容、地点（路线）、起止时间、责任人，参加活动的人数、参加活动的人员所在地域构成，活动的风险评估；（二）安全工作方案，包括安全工作组织系统、安全工作人员数量和岗位职责，场所建筑、设施的消防安全措施，车辆停放、疏导措施，现场秩序维护、人员疏导措施，食品卫生安全措施，突发事件和意外事故应急措施；
列举前两项分别核对
-/
def check_4bc68c1b298e_55 : Rule :=
  ⟨"申请举行大型宗教活动，应当提交下列材料", .must, "申请书，内容包括活动的目的、内容、地点（路线）、起止时间、责任人，参加活动的人数、参加活动的人员所在地域构成，活动的风险评估", "安全工作方案，包括安全工作组织系统、安全工作人员数量和岗位职责，场所建筑、设施的消防安全措施，车辆停放、疏导措施，现场秩序维护、人员疏导措施，食品卫生安全措施，突发事件和意外事故应急措施"⟩
theorem rule_4bc68c1b298e_55 (e : Evidence) (i : Position) :
    review check_4bc68c1b298e_55 e i = .fulfilled ↔
    e.applies check_4bc68c1b298e_55 i (words check_4bc68c1b298e_55 i) = .yes ∧
    e.fact check_4bc68c1b298e_55 i (words check_4bc68c1b298e_55 i) = .yes :=
  positive_iff check_4bc68c1b298e_55 e i
example : tests check_4bc68c1b298e_55 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十条（节选）　其范围和内容主要是：（一）制定、修改和解释地方性法规的事项；（二）需要由本级人民代表大会及其常务委员会决定的有关地方性法规实施中的重大问题的事项；
列举前两项归类核对
-/
def check_261e897a005c_10 : Rule :=
  ⟨"其范围和内容主要是", .member, "制定、修改和解释地方性法规的事项", "需要由本级人民代表大会及其常务委员会决定的有关地方性法规实施中的重大问题的事项"⟩
theorem rule_261e897a005c_10 (e : Evidence) (i : Position) :
    review check_261e897a005c_10 e i = .listed ↔
    e.applies check_261e897a005c_10 i (words check_261e897a005c_10 i) = .yes ∧
    e.fact check_261e897a005c_10 i (words check_261e897a005c_10 i) = .yes :=
  positive_iff check_261e897a005c_10 e i
example : tests check_261e897a005c_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、健康、安全等方面的保障；（二）关注未成年人的生理、心理状况和情感需求；
列举前两项分别核对
-/
def check_48f5db816f89_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .must, "为未成年人提供生活、健康、安全等方面的保障", "关注未成年人的生理、心理状况和情感需求"⟩
theorem rule_48f5db816f89_9 (e : Evidence) (i : Position) :
    review check_48f5db816f89_9 e i = .fulfilled ↔
    e.applies check_48f5db816f89_9 i (words check_48f5db816f89_9 i) = .yes ∧
    e.fact check_48f5db816f89_9 i (words check_48f5db816f89_9 i) = .yes :=
  positive_iff check_48f5db816f89_9 e i
example : tests check_48f5db816f89_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十五条（节选）　县级以上人民政府防汛指挥机构的主要职责：（一）贯彻执行有关防汛工作的法律、法规、规章和政策，并对执行情况进行监督、检查；（二）在上级防汛指挥机构和本级人民政府的领导下，组织、指挥本地区的防汛抗洪工作，协调处理有关问题；
列举前两项归类核对
-/
def check_1f2c3ed51a00_25 : Rule :=
  ⟨"县级以上人民政府防汛指挥机构的主要职责", .member, "贯彻执行有关防汛工作的法律、法规、规章和政策，并对执行情况进行监督、检查", "在上级防汛指挥机构和本级人民政府的领导下，组织、指挥本地区的防汛抗洪工作，协调处理有关问题"⟩
theorem rule_1f2c3ed51a00_25 (e : Evidence) (i : Position) :
    review check_1f2c3ed51a00_25 e i = .listed ↔
    e.applies check_1f2c3ed51a00_25 i (words check_1f2c3ed51a00_25 i) = .yes ∧
    e.fact check_1f2c3ed51a00_25 i (words check_1f2c3ed51a00_25 i) = .yes :=
  positive_iff check_1f2c3ed51a00_25 e i
example : tests check_1f2c3ed51a00_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第四条（节选）　县级以上人民政府广播电视行政部门负责本行政区域内的广播电视管理工作，其主要职责是：（一）贯彻实施与广播电视管理有关的法律、法规和政策；（二）制定并组织实施广播电视发展规划；
列举前两项归类核对
-/
def check_f2d1f22e0c42_4 : Rule :=
  ⟨"县级以上人民政府广播电视行政部门负责本行政区域内的广播电视管理工作，其主要职责是", .member, "贯彻实施与广播电视管理有关的法律、法规和政策", "制定并组织实施广播电视发展规划"⟩
theorem rule_f2d1f22e0c42_4 (e : Evidence) (i : Position) :
    review check_f2d1f22e0c42_4 e i = .listed ↔
    e.applies check_f2d1f22e0c42_4 i (words check_f2d1f22e0c42_4 i) = .yes ∧
    e.fact check_f2d1f22e0c42_4 i (words check_f2d1f22e0c42_4 i) = .yes :=
  positive_iff check_f2d1f22e0c42_4 e i
example : tests check_f2d1f22e0c42_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第四条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内技术市场的监督管理和服务工作，其主要职责是：（一）组织实施有关技术市场的法律法规；（二）负责技术合同的认定登记、技术交易信息发布和技术市场统计监测等工作；
列举前两项归类核对
-/
def check_ee87960ac23f_4 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门负责本行政区域内技术市场的监督管理和服务工作，其主要职责是", .member, "组织实施有关技术市场的法律法规", "负责技术合同的认定登记、技术交易信息发布和技术市场统计监测等工作"⟩
theorem rule_ee87960ac23f_4 (e : Evidence) (i : Position) :
    review check_ee87960ac23f_4 e i = .listed ↔
    e.applies check_ee87960ac23f_4 i (words check_ee87960ac23f_4 i) = .yes ∧
    e.fact check_ee87960ac23f_4 i (words check_ee87960ac23f_4 i) = .yes :=
  positive_iff check_ee87960ac23f_4 e i
example : tests check_ee87960ac23f_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十三条（节选）　市场监督管理部门在查处生产、销售假冒伪劣商品行为时，行使下列职权：（一）询问、调查涉嫌生产、销售假冒伪劣商品的经营者和相关人员，并要求提供与涉嫌生产、销售假冒伪劣商品行为有关的材料；（二）查询、复制与涉嫌生产、销售假冒伪劣商品行为有关的协议、账册、票据、文件、记录、视听资料、电子数据和其他材料；
列举前两项归类核对
-/
def check_bcf33b333e4e_13 : Rule :=
  ⟨"市场监督管理部门在查处生产、销售假冒伪劣商品行为时，行使下列职权", .member, "询问、调查涉嫌生产、销售假冒伪劣商品的经营者和相关人员，并要求提供与涉嫌生产、销售假冒伪劣商品行为有关的材料", "查询、复制与涉嫌生产、销售假冒伪劣商品行为有关的协议、账册、票据、文件、记录、视听资料、电子数据和其他材料"⟩
theorem rule_bcf33b333e4e_13 (e : Evidence) (i : Position) :
    review check_bcf33b333e4e_13 e i = .listed ↔
    e.applies check_bcf33b333e4e_13 i (words check_bcf33b333e4e_13 i) = .yes ∧
    e.fact check_bcf33b333e4e_13 i (words check_bcf33b333e4e_13 i) = .yes :=
  positive_iff check_bcf33b333e4e_13 e i
example : tests check_bcf33b333e4e_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第七条（节选）　县级以上气象主管机构的主要职责：（一）贯彻实施气象法律法规，开展本行政区域内气象及其灾害防御知识的宣传；（二）制定本行政区域内气象事业发展规划，负责地方气象事业的建设和管理；
列举前两项归类核对
-/
def check_5b1655f14cd9_7 : Rule :=
  ⟨"县级以上气象主管机构的主要职责", .member, "贯彻实施气象法律法规，开展本行政区域内气象及其灾害防御知识的宣传", "制定本行政区域内气象事业发展规划，负责地方气象事业的建设和管理"⟩
theorem rule_5b1655f14cd9_7 (e : Evidence) (i : Position) :
    review check_5b1655f14cd9_7 e i = .listed ↔
    e.applies check_5b1655f14cd9_7 i (words check_5b1655f14cd9_7 i) = .yes ∧
    e.fact check_5b1655f14cd9_7 i (words check_5b1655f14cd9_7 i) = .yes :=
  positive_iff check_5b1655f14cd9_7 e i
example : tests check_5b1655f14cd9_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第八条（节选）　地方气象事业项目主要包括：（一）为经济建设和防灾减灾服务设置的气象机构、气象探测和通信设施、气象预报预警发布系统、电视天气预报制作系统等；（二）城市环境气象预报、合理开发利用和保护气候资源、气象灾害防御；
列举前两项归类核对
-/
def check_5b1655f14cd9_8 : Rule :=
  ⟨"地方气象事业项目主要包括", .member, "为经济建设和防灾减灾服务设置的气象机构、气象探测和通信设施、气象预报预警发布系统、电视天气预报制作系统等", "城市环境气象预报、合理开发利用和保护气候资源、气象灾害防御"⟩
theorem rule_5b1655f14cd9_8 (e : Evidence) (i : Position) :
    review check_5b1655f14cd9_8 e i = .listed ↔
    e.applies check_5b1655f14cd9_8 i (words check_5b1655f14cd9_8 i) = .yes ∧
    e.fact check_5b1655f14cd9_8 i (words check_5b1655f14cd9_8 i) = .yes :=
  positive_iff check_5b1655f14cd9_8 e i
example : tests check_5b1655f14cd9_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第九条（节选）　气象灾害防御规划主要包括下列内容：（一）气象灾害防御的指导思想、原则、目标和任务；（二）气象灾害发生发展规律和防御工作现状；
列举前两项归类核对
-/
def check_fbe069d32dbf_9 : Rule :=
  ⟨"气象灾害防御规划主要包括下列内容", .member, "气象灾害防御的指导思想、原则、目标和任务", "气象灾害发生发展规律和防御工作现状"⟩
theorem rule_fbe069d32dbf_9 (e : Evidence) (i : Position) :
    review check_fbe069d32dbf_9 e i = .listed ↔
    e.applies check_fbe069d32dbf_9 i (words check_fbe069d32dbf_9 i) = .yes ∧
    e.fact check_fbe069d32dbf_9 i (words check_fbe069d32dbf_9 i) = .yes :=
  positive_iff check_fbe069d32dbf_9 e i
example : tests check_fbe069d32dbf_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省法治宣传教育若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a161ed2da92e2b
原文节选
第三条（节选）　法治宣传教育的主要内容包括：（一）习近平法治思想；（二）宪法的规定、原则和精神；
列举前两项归类核对
-/
def check_6c35e2814077_3 : Rule :=
  ⟨"法治宣传教育的主要内容包括", .member, "习近平法治思想", "宪法的规定、原则和精神"⟩
theorem rule_6c35e2814077_3 (e : Evidence) (i : Position) :
    review check_6c35e2814077_3 e i = .listed ↔
    e.applies check_6c35e2814077_3 i (words check_6c35e2814077_3 i) = .yes ∧
    e.fact check_6c35e2814077_3 i (words check_6c35e2814077_3 i) = .yes :=
  positive_iff check_6c35e2814077_3 e i
example : tests check_6c35e2814077_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十五条（节选）　对列入严重失信主体名单的信用主体，有关国家机关应当严格依照法律、法规和国家有关规定采取以下惩戒措施：（一）限制或者禁止进入相关行业；（二）限制相关任职资格；
列举前两项分别核对
-/
def check_8569de9331d4_35 : Rule :=
  ⟨"对列入严重失信主体名单的信用主体，有关国家机关应当严格依照法律、法规和国家有关规定采取以下惩戒措施", .must, "限制或者禁止进入相关行业", "限制相关任职资格"⟩
theorem rule_8569de9331d4_35 (e : Evidence) (i : Position) :
    review check_8569de9331d4_35 e i = .fulfilled ↔
    e.applies check_8569de9331d4_35 i (words check_8569de9331d4_35 i) = .yes ∧
    e.fact check_8569de9331d4_35 i (words check_8569de9331d4_35 i) = .yes :=
  positive_iff check_8569de9331d4_35 e i
example : tests check_8569de9331d4_35 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十七条（节选）　科协在科普工作方面的职责是：（一）传播科学精神和科学思想，普及科学知识和科学方法，反对封建迷信，揭露和抵制各种伪科学、反科学行为；（二）利用科技馆、青少年科技活动中心等科普设施，多形式、多渠道地开展经常性的科普活动，提高青少年科学技术素质；
列举前两项归类核对
-/
def check_084502eb7457_17 : Rule :=
  ⟨"科协在科普工作方面的职责是", .member, "传播科学精神和科学思想，普及科学知识和科学方法，反对封建迷信，揭露和抵制各种伪科学、反科学行为", "利用科技馆、青少年科技活动中心等科普设施，多形式、多渠道地开展经常性的科普活动，提高青少年科学技术素质"⟩
theorem rule_084502eb7457_17 (e : Evidence) (i : Position) :
    review check_084502eb7457_17 e i = .listed ↔
    e.applies check_084502eb7457_17 i (words check_084502eb7457_17 i) = .yes ∧
    e.fact check_084502eb7457_17 i (words check_084502eb7457_17 i) = .yes :=
  positive_iff check_084502eb7457_17 e i
example : tests check_084502eb7457_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第八条（节选）　行政执法监督的主要内容：（一）法律、法规、规章实施情况；（二）制定的规范性文件的合法性和适当性；
列举前两项归类核对
-/
def check_36cd3de60d74_8 : Rule :=
  ⟨"行政执法监督的主要内容", .member, "法律、法规、规章实施情况", "制定的规范性文件的合法性和适当性"⟩
theorem rule_36cd3de60d74_8 (e : Evidence) (i : Position) :
    review check_36cd3de60d74_8 e i = .listed ↔
    e.applies check_36cd3de60d74_8 i (words check_36cd3de60d74_8 i) = .yes ∧
    e.fact check_36cd3de60d74_8 i (words check_36cd3de60d74_8 i) = .yes :=
  positive_iff check_36cd3de60d74_8 e i
example : tests check_36cd3de60d74_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第四十三条（节选）　县级以上人民政府应当将下列事项及时报送本级人大常委会备案：（一）有关预算方面的规章、决定和命令；（二）有关预算管理体制和管理办法的规范性文件；
列举前两项分别核对
-/
def check_82d8b8c1f167_43 : Rule :=
  ⟨"县级以上人民政府应当将下列事项及时报送本级人大常委会备案", .must, "有关预算方面的规章、决定和命令", "有关预算管理体制和管理办法的规范性文件"⟩
theorem rule_82d8b8c1f167_43 (e : Evidence) (i : Position) :
    review check_82d8b8c1f167_43 e i = .fulfilled ↔
    e.applies check_82d8b8c1f167_43 i (words check_82d8b8c1f167_43 i) = .yes ∧
    e.fact check_82d8b8c1f167_43 i (words check_82d8b8c1f167_43 i) = .yes :=
  positive_iff check_82d8b8c1f167_43 e i
example : tests check_82d8b8c1f167_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第八条（节选）　管理局的主要职责是：（一）贯彻执行国家有关自然保护的法律、法规和方针、政策；（二）根据国家有关规定和技术规程科学编制保护区总体规划，按照程序报批并组织实施；
列举前两项归类核对
-/
def check_1e1f4e18ed9e_8 : Rule :=
  ⟨"管理局的主要职责是", .member, "贯彻执行国家有关自然保护的法律、法规和方针、政策", "根据国家有关规定和技术规程科学编制保护区总体规划，按照程序报批并组织实施"⟩
theorem rule_1e1f4e18ed9e_8 (e : Evidence) (i : Position) :
    review check_1e1f4e18ed9e_8 e i = .listed ↔
    e.applies check_1e1f4e18ed9e_8 i (words check_1e1f4e18ed9e_8 i) = .yes ∧
    e.fact check_1e1f4e18ed9e_8 i (words check_1e1f4e18ed9e_8 i) = .yes :=
  positive_iff check_1e1f4e18ed9e_8 e i
example : tests check_1e1f4e18ed9e_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第九条（节选）　保护站的主要职责是：（一）贯彻执行国家有关自然保护的法律、法规和方针、政策；（二）依法保护和管理森林、野生动植物、冰川等自然资源和自然环境；
列举前两项归类核对
-/
def check_1e1f4e18ed9e_9 : Rule :=
  ⟨"保护站的主要职责是", .member, "贯彻执行国家有关自然保护的法律、法规和方针、政策", "依法保护和管理森林、野生动植物、冰川等自然资源和自然环境"⟩
theorem rule_1e1f4e18ed9e_9 (e : Evidence) (i : Position) :
    review check_1e1f4e18ed9e_9 e i = .listed ↔
    e.applies check_1e1f4e18ed9e_9 i (words check_1e1f4e18ed9e_9 i) = .yes ∧
    e.fact check_1e1f4e18ed9e_9 i (words check_1e1f4e18ed9e_9 i) = .yes :=
  positive_iff check_1e1f4e18ed9e_9 e i
example : tests check_1e1f4e18ed9e_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
