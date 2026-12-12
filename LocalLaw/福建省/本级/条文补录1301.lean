import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第四条（节选）　在保护区内，禁止围缯和拖网作业；
直接禁止行为
-/
def check_2b5ab6ebacc1_4 : Rule := ⟨.direct, "在保护区内，", "", "围缯和拖网作业"⟩
theorem rule_2b5ab6ebacc1_4 (e : Evidence) :
    review check_2b5ab6ebacc1_4 e = .conflict ↔ conflictFacts check_2b5ab6ebacc1_4 e :=
  conflict_iff check_2b5ab6ebacc1_4 e
example : tests check_2b5ab6ebacc1_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第八条（节选）　禁止在保护区内新建工业排污口。
直接禁止行为
-/
def check_2b5ab6ebacc1_8 : Rule := ⟨.direct, "", "", "在保护区内新建工业排污口"⟩
theorem rule_2b5ab6ebacc1_8 (e : Evidence) :
    review check_2b5ab6ebacc1_8 e = .conflict ↔ conflictFacts check_2b5ab6ebacc1_8 e :=
  conflict_iff check_2b5ab6ebacc1_8 e
example : tests check_2b5ab6ebacc1_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第二十一条（节选）　禁止发展污染环境、资源能源消耗大的项目。
直接禁止行为
-/
def check_f566009be44a_21 : Rule := ⟨.direct, "", "", "发展污染环境、资源能源消耗大的项目"⟩
theorem rule_f566009be44a_21 (e : Evidence) :
    review check_f566009be44a_21 e = .conflict ↔ conflictFacts check_f566009be44a_21 e :=
  conflict_iff check_f566009be44a_21 e
example : tests check_f566009be44a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第十四条（节选）　严格保护古树名木，禁止引进与当地生态环境不相协调的外来生物物种。
直接禁止行为
-/
def check_1a48c0d79d73_14 : Rule := ⟨.direct, "严格保护古树名木，", "", "引进与当地生态环境不相协调的外来生物物种"⟩
theorem rule_1a48c0d79d73_14 (e : Evidence) :
    review check_1a48c0d79d73_14 e = .conflict ↔ conflictFacts check_1a48c0d79d73_14 e :=
  conflict_iff check_1a48c0d79d73_14 e
example : tests check_1a48c0d79d73_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十五条（节选）　任何单位或者个人不得假冒专利或者非法实施他人专利；
直接禁止行为
-/
def check_cb3d125c8f0f_25 : Rule := ⟨.direct, "任何单位或者个人", "", "假冒专利或者非法实施他人专利"⟩
theorem rule_cb3d125c8f0f_25 (e : Evidence) :
    review check_cb3d125c8f0f_25 e = .conflict ↔ conflictFacts check_cb3d125c8f0f_25 e :=
  conflict_iff check_cb3d125c8f0f_25 e
example : tests check_cb3d125c8f0f_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十九条（节选）　禁止利用适龄儿童、少年卖艺、乞讨。
直接禁止行为
-/
def check_6d460a97e7f6_19 : Rule := ⟨.direct, "", "", "利用适龄儿童、少年卖艺、乞讨"⟩
theorem rule_6d460a97e7f6_19 (e : Evidence) :
    review check_6d460a97e7f6_19 e = .conflict ↔ conflictFacts check_6d460a97e7f6_19 e :=
  conflict_iff check_6d460a97e7f6_19 e
example : tests check_6d460a97e7f6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第三十三条（节选）　教师不得从事有偿补课活动或者强制、变相强制学生参加有偿补课活动。
直接禁止行为
-/
def check_6d460a97e7f6_33 : Rule := ⟨.direct, "教师", "", "从事有偿补课活动或者强制、变相强制学生参加有偿补课活动"⟩
theorem rule_6d460a97e7f6_33 (e : Evidence) :
    review check_6d460a97e7f6_33 e = .conflict ↔ conflictFacts check_6d460a97e7f6_33 e :=
  conflict_iff check_6d460a97e7f6_33 e
example : tests check_6d460a97e7f6_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第五十九条（节选）　禁止学校收取与义务教育阶段入学挂钩的捐资和物品赞助。
直接禁止行为
-/
def check_6d460a97e7f6_59 : Rule := ⟨.direct, "", "", "学校收取与义务教育阶段入学挂钩的捐资和物品赞助"⟩
theorem rule_6d460a97e7f6_59 (e : Evidence) :
    review check_6d460a97e7f6_59 e = .conflict ↔ conflictFacts check_6d460a97e7f6_59 e :=
  conflict_iff check_6d460a97e7f6_59 e
example : tests check_6d460a97e7f6_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省乡镇人民代表大会主席团工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff1c364056
原文节选
第二条（节选）　主席团成员不得担任国家行政机关的职务；
直接禁止行为
-/
def check_69dc0f3d9009_2 : Rule := ⟨.direct, "主席团成员", "", "担任国家行政机关的职务"⟩
theorem rule_69dc0f3d9009_2 (e : Evidence) :
    review check_69dc0f3d9009_2 e = .conflict ↔ conflictFacts check_69dc0f3d9009_2 e :=
  conflict_iff check_69dc0f3d9009_2 e
example : tests check_69dc0f3d9009_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第九条（节选）　市、县（区）人民政府不得制定定价目录。
直接禁止行为
-/
def check_888be99381b8_9 : Rule := ⟨.direct, "市、县（区）人民政府", "", "制定定价目录"⟩
theorem rule_888be99381b8_9 (e : Evidence) :
    review check_888be99381b8_9 e = .conflict ↔ conflictFacts check_888be99381b8_9 e :=
  conflict_iff check_888be99381b8_9 e
example : tests check_888be99381b8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第四条（节选）　企业制定规章制度，不得与法律、法规相抵触。
直接禁止行为
-/
def check_f623fb229e98_4 : Rule := ⟨.direct, "企业制定规章制度，", "", "与法律、法规相抵触"⟩
theorem rule_f623fb229e98_4 (e : Evidence) :
    review check_f623fb229e98_4 e = .conflict ↔ conflictFacts check_f623fb229e98_4 e :=
  conflict_iff check_f623fb229e98_4 e
example : tests check_f623fb229e98_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省企业职工合法权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286280f8218d
原文节选
第十五条（节选）　严禁企业招用童工。
直接禁止行为
-/
def check_f623fb229e98_15 : Rule := ⟨.direct, "", "", "企业招用童工"⟩
theorem rule_f623fb229e98_15 (e : Evidence) :
    review check_f623fb229e98_15 e = .conflict ↔ conflictFacts check_f623fb229e98_15 e :=
  conflict_iff check_f623fb229e98_15 e
example : tests check_f623fb229e98_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第五条（节选）　企业规章制度不得与集体合同的规定相抵触。
直接禁止行为
-/
def check_4f4d54f4ee91_5 : Rule := ⟨.direct, "企业规章制度", "", "与集体合同的规定相抵触"⟩
theorem rule_4f4d54f4ee91_5 (e : Evidence) :
    review check_4f4d54f4ee91_5 e = .conflict ↔ conflictFacts check_4f4d54f4ee91_5 e :=
  conflict_iff check_4f4d54f4ee91_5 e
example : tests check_4f4d54f4ee91_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第九条（节选）　双方协商代表不得互相兼任。
直接禁止行为
-/
def check_4f4d54f4ee91_9 : Rule := ⟨.direct, "双方协商代表", "", "互相兼任"⟩
theorem rule_4f4d54f4ee91_9 (e : Evidence) :
    review check_4f4d54f4ee91_9 e = .conflict ↔ conflictFacts check_4f4d54f4ee91_9 e :=
  conflict_iff check_4f4d54f4ee91_9 e
example : tests check_4f4d54f4ee91_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第三十四条（节选）　在行政许可事项清单之外，不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定、实施行政许可。
直接禁止行为
-/
def check_4cd3ec951b68_34 : Rule := ⟨.direct, "在行政许可事项清单之外，", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定、实施行政许可"⟩
theorem rule_4cd3ec951b68_34 (e : Evidence) :
    review check_4cd3ec951b68_34 e = .conflict ↔ conflictFacts check_4cd3ec951b68_34 e :=
  conflict_iff check_4cd3ec951b68_34 e
example : tests check_4cd3ec951b68_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第五十五条（节选）　不得滥用行政权力排除、限制竞争。
直接禁止行为
-/
def check_4cd3ec951b68_55 : Rule := ⟨.direct, "", "", "滥用行政权力排除、限制竞争"⟩
theorem rule_4cd3ec951b68_55 (e : Evidence) :
    review check_4cd3ec951b68_55 e = .conflict ↔ conflictFacts check_4cd3ec951b68_55 e :=
  conflict_iff check_4cd3ec951b68_55 e
example : tests check_4cd3ec951b68_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十五条（节选）　禁止利用体育经营活动从事邪教、赌博、色情等危害社会治安的违法活动。
直接禁止行为
-/
def check_a3a2749317dd_15 : Rule := ⟨.direct, "", "", "利用体育经营活动从事邪教、赌博、色情等危害社会治安的违法活动"⟩
theorem rule_a3a2749317dd_15 (e : Evidence) :
    review check_a3a2749317dd_15 e = .conflict ↔ conflictFacts check_a3a2749317dd_15 e :=
  conflict_iff check_a3a2749317dd_15 e
example : tests check_a3a2749317dd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第九条（节选）　规范地方招商引资法规制度，严禁违法违规给予政策优惠行为；
直接禁止行为
-/
def check_189e56389d61_9 : Rule := ⟨.direct, "规范地方招商引资法规制度，", "", "违法违规给予政策优惠行为"⟩
theorem rule_189e56389d61_9 (e : Evidence) :
    review check_189e56389d61_9 e = .conflict ↔ conflictFacts check_189e56389d61_9 e :=
  conflict_iff check_189e56389d61_9 e
example : tests check_189e56389d61_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十八条（节选）　不得以征求意见等方式代替公平竞争审查。
直接禁止行为
-/
def check_189e56389d61_28 : Rule := ⟨.direct, "", "", "以征求意见等方式代替公平竞争审查"⟩
theorem rule_189e56389d61_28 (e : Evidence) :
    review check_189e56389d61_28 e = .conflict ↔ conflictFacts check_189e56389d61_28 e :=
  conflict_iff check_189e56389d61_28 e
example : tests check_189e56389d61_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第三十六条（节选）　监督检查部门及其工作人员对调查中知悉的个人信息和商业秘密负有保密义务，不得泄露或者非法向他人提供。
直接禁止行为
-/
def check_189e56389d61_36 : Rule := ⟨.direct, "监督检查部门及其工作人员对调查中知悉的个人信息和商业秘密负有保密义务，", "", "泄露或者非法向他人提供"⟩
theorem rule_189e56389d61_36 (e : Evidence) :
    review check_189e56389d61_36 e = .conflict ↔ conflictFacts check_189e56389d61_36 e :=
  conflict_iff check_189e56389d61_36 e
example : tests check_189e56389d61_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十八条（节选）　不得任意砍伐、采摘、践踏公路绿化带的树木、花草。
直接禁止行为
-/
def check_aafcd7199ffd_18 : Rule := ⟨.direct, "", "", "任意砍伐、采摘、践踏公路绿化带的树木、花草"⟩
theorem rule_aafcd7199ffd_18 (e : Evidence) :
    review check_aafcd7199ffd_18 e = .conflict ↔ conflictFacts check_aafcd7199ffd_18 e :=
  conflict_iff check_aafcd7199ffd_18 e
example : tests check_aafcd7199ffd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第六条（节选）　不符合质量标准的产品，不得出厂和销售。
直接禁止行为
-/
def check_258f51bbffcd_6 : Rule := ⟨.direct, "不符合质量标准的产品，", "", "出厂和销售"⟩
theorem rule_258f51bbffcd_6 (e : Evidence) :
    review check_258f51bbffcd_6 e = .conflict ↔ conflictFacts check_258f51bbffcd_6 e :=
  conflict_iff check_258f51bbffcd_6 e
example : tests check_258f51bbffcd_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十五条（节选）　禁止伪造、变造或者使用伪造、变造的农业机械登记证书、号牌、准用（行驶）证、操作（驾驶）证、检验合格标志和保险标志。
直接禁止行为
-/
def check_258f51bbffcd_15 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的农业机械登记证书、号牌、准用（行驶）证、操作（驾驶）证、检验合格标志和保险标志"⟩
theorem rule_258f51bbffcd_15 (e : Evidence) :
    review check_258f51bbffcd_15 e = .conflict ↔ conflictFacts check_258f51bbffcd_15 e :=
  conflict_iff check_258f51bbffcd_15 e
example : tests check_258f51bbffcd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十六条（节选）　禁止擅自挖掘、占用机耕道。
擅自行为限制
-/
def check_258f51bbffcd_26 : Rule := ⟨.unilateral, "", "擅自", "挖掘、占用机耕道"⟩
theorem rule_258f51bbffcd_26 (e : Evidence) :
    review check_258f51bbffcd_26 e = .conflict ↔ conflictFacts check_258f51bbffcd_26 e :=
  conflict_iff check_258f51bbffcd_26 e
example : tests check_258f51bbffcd_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十九条（节选）　复检机构从农业农村、海洋与渔业等主管部门推荐的具有资质的检测机构中确定，与初检机构不得为同一机构。
直接禁止行为
-/
def check_7638779670e2_39 : Rule := ⟨.direct, "复检机构从农业农村、海洋与渔业等主管部门推荐的具有资质的检测机构中确定，与初检机构", "", "为同一机构"⟩
theorem rule_7638779670e2_39 (e : Evidence) :
    review check_7638779670e2_39 e = .conflict ↔ conflictFacts check_7638779670e2_39 e :=
  conflict_iff check_7638779670e2_39 e
example : tests check_7638779670e2_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十五条（节选）　禁止农民专业合作社吸收公众存款或者从事非法集资活动。
直接禁止行为
-/
def check_a8884e08eb54_15 : Rule := ⟨.direct, "", "", "农民专业合作社吸收公众存款或者从事非法集资活动"⟩
theorem rule_a8884e08eb54_15 (e : Evidence) :
    review check_a8884e08eb54_15 e = .conflict ↔ conflictFacts check_a8884e08eb54_15 e :=
  conflict_iff check_a8884e08eb54_15 e
example : tests check_a8884e08eb54_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第五条（节选）　严禁任何单位和个人强迫华侨捐赠或者向华侨摊派。
直接禁止行为
-/
def check_6549541c9c36_5 : Rule := ⟨.direct, "", "", "任何单位和个人强迫华侨捐赠或者向华侨摊派"⟩
theorem rule_6549541c9c36_5 (e : Evidence) :
    review check_6549541c9c36_5 e = .conflict ↔ conflictFacts check_6549541c9c36_5 e :=
  conflict_iff check_6549541c9c36_5 e
example : tests check_6549541c9c36_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第二十九条（节选）　华侨捐赠财产及其增值受法律保护，任何单位和个人不得侵占、挪用和损毁。
直接禁止行为
-/
def check_adcfa1acd905_29 : Rule := ⟨.direct, "华侨捐赠财产及其增值受法律保护，任何单位和个人", "", "侵占、挪用和损毁"⟩
theorem rule_adcfa1acd905_29 (e : Evidence) :
    review check_adcfa1acd905_29 e = .conflict ↔ conflictFacts check_adcfa1acd905_29 e :=
  conflict_iff check_adcfa1acd905_29 e
example : tests check_adcfa1acd905_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十五条（节选）　公民参加县、乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_27c48bbf3fdd_35 : Rule := ⟨.direct, "公民参加县、乡两级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_27c48bbf3fdd_35 (e : Evidence) :
    review check_27c48bbf3fdd_35 e = .conflict ↔ conflictFacts check_27c48bbf3fdd_35 e :=
  conflict_iff check_27c48bbf3fdd_35 e
example : tests check_27c48bbf3fdd_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十七条（节选）　代表候选人及其近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_27c48bbf3fdd_47 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任监票人、计票人"⟩
theorem rule_27c48bbf3fdd_47 (e : Evidence) :
    review check_27c48bbf3fdd_47 e = .conflict ↔ conflictFacts check_27c48bbf3fdd_47 e :=
  conflict_iff check_27c48bbf3fdd_47 e
example : tests check_27c48bbf3fdd_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第四十二条（节选）　任何个人和组织未经国家安全机关同意，不得拍摄、复印、扫描、留存国家安全机关工作人员执法证件；
须事先取得同意
-/
def check_d97fede34703_42 : Rule := ⟨.prior .consent, "任何个人和组织未经国家安全机关同意，", "未经国家安全机关同意", "拍摄、复印、扫描、留存国家安全机关工作人员执法证件"⟩
theorem rule_d97fede34703_42 (e : Evidence) :
    review check_d97fede34703_42 e = .conflict ↔ conflictFacts check_d97fede34703_42 e :=
  conflict_iff check_d97fede34703_42 e
example : tests check_d97fede34703_42 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第三十二条（节选）　禁止将危险废物混入非危险废物以及不相容危险废物混存混放。
直接禁止行为
-/
def check_6ab292aad60d_32 : Rule := ⟨.direct, "", "", "将危险废物混入非危险废物以及不相容危险废物混存混放"⟩
theorem rule_6ab292aad60d_32 (e : Evidence) :
    review check_6ab292aad60d_32 e = .conflict ↔ conflictFacts check_6ab292aad60d_32 e :=
  conflict_iff check_6ab292aad60d_32 e
example : tests check_6ab292aad60d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第三条（节选）　土地权属争议解决前，任何一方不得改变土地利用现状或破坏地上附着物。
直接禁止行为
-/
def check_e799d3fb3980_3 : Rule := ⟨.direct, "土地权属争议解决前，任何一方", "", "改变土地利用现状或破坏地上附着物"⟩
theorem rule_e799d3fb3980_3 (e : Evidence) :
    review check_e799d3fb3980_3 e = .conflict ↔ conflictFacts check_e799d3fb3980_3 e :=
  conflict_iff check_e799d3fb3980_3 e
example : tests check_e799d3fb3980_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第七条（节选）　经依法批准的国土空间规划，不得随意修改；
直接禁止行为
-/
def check_a6764ba02342_7 : Rule := ⟨.direct, "经依法批准的国土空间规划，", "", "随意修改"⟩
theorem rule_a6764ba02342_7 (e : Evidence) :
    review check_a6764ba02342_7 e = .conflict ↔ conflictFacts check_a6764ba02342_7 e :=
  conflict_iff check_a6764ba02342_7 e
example : tests check_a6764ba02342_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第二十五条（节选）　禁止无证或者超越资质证书规定的经营范围承担供水设施的勘察、设计、施工、监理任务。
直接禁止行为
-/
def check_0188c5294eeb_25 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围承担供水设施的勘察、设计、施工、监理任务"⟩
theorem rule_0188c5294eeb_25 (e : Evidence) :
    review check_0188c5294eeb_25 e = .conflict ↔ conflictFacts check_0188c5294eeb_25 e :=
  conflict_iff check_0188c5294eeb_25 e
example : tests check_0188c5294eeb_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十三条（节选）　禁止擅自改变用水性质。
擅自行为限制
-/
def check_0188c5294eeb_43 : Rule := ⟨.unilateral, "", "擅自", "改变用水性质"⟩
theorem rule_0188c5294eeb_43 (e : Evidence) :
    review check_0188c5294eeb_43 e = .conflict ↔ conflictFacts check_0188c5294eeb_43 e :=
  conflict_iff check_0188c5294eeb_43 e
example : tests check_0188c5294eeb_43 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十七条（节选）　任何单位和个人不得擅自关闭、闲置、拆除生活垃圾转运、处置设施、场所；
擅自行为限制
-/
def check_d29a035b8004_17 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "关闭、闲置、拆除生活垃圾转运、处置设施、场所"⟩
theorem rule_d29a035b8004_17 (e : Evidence) :
    review check_d29a035b8004_17 e = .conflict ↔ conflictFacts check_d29a035b8004_17 e :=
  conflict_iff check_d29a035b8004_17 e
example : tests check_d29a035b8004_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十二条（节选）　禁止将餐厨垃圾及其加工物用于食品生产加工；
直接禁止行为
-/
def check_d29a035b8004_42 : Rule := ⟨.direct, "", "", "将餐厨垃圾及其加工物用于食品生产加工"⟩
theorem rule_d29a035b8004_42 (e : Evidence) :
    review check_d29a035b8004_42 e = .conflict ↔ conflictFacts check_d29a035b8004_42 e :=
  conflict_iff check_d29a035b8004_42 e
example : tests check_d29a035b8004_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十二条（节选）　园林绿地内的文物古迹应严格保护，不得随意改建、拆迁。
直接禁止行为
-/
def check_437065f75dd8_22 : Rule := ⟨.direct, "园林绿地内的文物古迹应严格保护，", "", "随意改建、拆迁"⟩
theorem rule_437065f75dd8_22 (e : Evidence) :
    review check_437065f75dd8_22 e = .conflict ↔ conflictFacts check_437065f75dd8_22 e :=
  conflict_iff check_437065f75dd8_22 e
example : tests check_437065f75dd8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十二条（节选）　城市新区的开发和旧城区的改建，不得在通风廊道上新建高层建筑群及其他影响大气扩散条件的项目。
直接禁止行为
-/
def check_451fcd34a361_12 : Rule := ⟨.direct, "城市新区的开发和旧城区的改建，", "", "在通风廊道上新建高层建筑群及其他影响大气扩散条件的项目"⟩
theorem rule_451fcd34a361_12 (e : Evidence) :
    review check_451fcd34a361_12 e = .conflict ↔ conflictFacts check_451fcd34a361_12 e :=
  conflict_iff check_451fcd34a361_12 e
example : tests check_451fcd34a361_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十一条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_451fcd34a361_31 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_451fcd34a361_31 (e : Evidence) :
    review check_451fcd34a361_31 e = .conflict ↔ conflictFacts check_451fcd34a361_31 e :=
  conflict_iff check_451fcd34a361_31 e
example : tests check_451fcd34a361_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十一条（节选）　禁止生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料。
直接禁止行为
-/
def check_451fcd34a361_61 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车船、非道路移动机械用燃料"⟩
theorem rule_451fcd34a361_61 (e : Evidence) :
    review check_451fcd34a361_61 e = .conflict ↔ conflictFacts check_451fcd34a361_61 e :=
  conflict_iff check_451fcd34a361_61 e
example : tests check_451fcd34a361_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十四条（节选）　本省行政区域内禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_451fcd34a361_64 : Rule := ⟨.direct, "本省行政区域内", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_451fcd34a361_64 (e : Evidence) :
    review check_451fcd34a361_64 e = .conflict ↔ conflictFacts check_451fcd34a361_64 e :=
  conflict_iff check_451fcd34a361_64 e
example : tests check_451fcd34a361_64 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十条（节选）　禁止侵犯妇女的生命权、身体权、健康权、姓名权、肖像权、名誉权、隐私权等人格权益。
直接禁止行为
-/
def check_6b6067f62677_20 : Rule := ⟨.direct, "", "", "侵犯妇女的生命权、身体权、健康权、姓名权、肖像权、名誉权、隐私权等人格权益"⟩
theorem rule_6b6067f62677_20 (e : Evidence) :
    review check_6b6067f62677_20 e = .conflict ↔ conflictFacts check_6b6067f62677_20 e :=
  conflict_iff check_6b6067f62677_20 e
example : tests check_6b6067f62677_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十条（节选）　禁止对妇女的身体和精神实施家庭暴力行为。
直接禁止行为
-/
def check_6b6067f62677_50 : Rule := ⟨.direct, "", "", "对妇女的身体和精神实施家庭暴力行为"⟩
theorem rule_6b6067f62677_50 (e : Evidence) :
    review check_6b6067f62677_50 e = .conflict ↔ conflictFacts check_6b6067f62677_50 e :=
  conflict_iff check_6b6067f62677_50 e
example : tests check_6b6067f62677_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十二条（节选）　信教公民按照宗教习惯在本人住所内进行的宗教生活，不得影响他人生产、生活。
直接禁止行为
-/
def check_ac423f2b220e_42 : Rule := ⟨.direct, "信教公民按照宗教习惯在本人住所内进行的宗教生活，", "", "影响他人生产、生活"⟩
theorem rule_ac423f2b220e_42 (e : Evidence) :
    review check_ac423f2b220e_42 e = .conflict ↔ conflictFacts check_ac423f2b220e_42 e :=
  conflict_iff check_ac423f2b220e_42 e
example : tests check_ac423f2b220e_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第三条（节选）　不得私设会计账簿。
直接禁止行为
-/
def check_f07590512103_3 : Rule := ⟨.direct, "", "", "私设会计账簿"⟩
theorem rule_f07590512103_3 (e : Evidence) :
    review check_f07590512103_3 e = .conflict ↔ conflictFacts check_f07590512103_3 e :=
  conflict_iff check_f07590512103_3 e
example : tests check_f07590512103_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第二十八条（节选）　与总会计师、会计机构负责人、会计主管人员有上述关系的，也不得担任本单位的出纳。
直接禁止行为
-/
def check_f07590512103_28 : Rule := ⟨.direct, "与总会计师、会计机构负责人、会计主管人员有上述关系的，也", "", "担任本单位的出纳"⟩
theorem rule_f07590512103_28 (e : Evidence) :
    review check_f07590512103_28 e = .conflict ↔ conflictFacts check_f07590512103_28 e :=
  conflict_iff check_f07590512103_28 e
example : tests check_f07590512103_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国农村土地承包法》若干问题的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7710537f5
原文节选
第三条（节选）　农村土地发包方不得以村规民约为由侵犯妇女的农村土地承包权益。
直接禁止行为
-/
def check_7391ba17d580_3 : Rule := ⟨.direct, "农村土地发包方", "", "以村规民约为由侵犯妇女的农村土地承包权益"⟩
theorem rule_7391ba17d580_3 (e : Evidence) :
    review check_7391ba17d580_3 e = .conflict ↔ conflictFacts check_7391ba17d580_3 e :=
  conflict_iff check_7391ba17d580_3 e
example : tests check_7391ba17d580_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第三十八条（节选）　航空器、空飘物、水上水下航行器等未经批准不得进入外事活动、重大安全保卫任务警卫区域、重大活动举办场所、突发事件处置现场等限制区域。
须事先取得批准
-/
def check_9a3a72d2880f_38 : Rule := ⟨.prior .approval, "航空器、空飘物、水上水下航行器等未经批准", "未经批准", "进入外事活动、重大安全保卫任务警卫区域、重大活动举办场所、突发事件处置现场等限制区域"⟩
theorem rule_9a3a72d2880f_38 (e : Evidence) :
    review check_9a3a72d2880f_38 e = .conflict ↔ conflictFacts check_9a3a72d2880f_38 e :=
  conflict_iff check_9a3a72d2880f_38 e
example : tests check_9a3a72d2880f_38 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第三十二条（节选）　转让国有建设用地使用权的，受让方不得擅自变更原出让合同确定的规划条件。
擅自行为限制
-/
def check_8bb9819fece5_32 : Rule := ⟨.unilateral, "转让国有建设用地使用权的，受让方", "擅自", "变更原出让合同确定的规划条件"⟩
theorem rule_8bb9819fece5_32 (e : Evidence) :
    review check_8bb9819fece5_32 e = .conflict ↔ conflictFacts check_8bb9819fece5_32 e :=
  conflict_iff check_8bb9819fece5_32 e
example : tests check_8bb9819fece5_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十八条（节选）　工会所属的企业、事业单位的资产，任何单位和个人不得侵占、挪用。
直接禁止行为
-/
def check_e6a3cf3b0c02_48 : Rule := ⟨.direct, "工会所属的企业、事业单位的资产，任何单位和个人", "", "侵占、挪用"⟩
theorem rule_e6a3cf3b0c02_48 (e : Evidence) :
    review check_e6a3cf3b0c02_48 e = .conflict ↔ conflictFacts check_e6a3cf3b0c02_48 e :=
  conflict_iff check_e6a3cf3b0c02_48 e
example : tests check_e6a3cf3b0c02_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十五条（节选）　严禁毁弃、隐匿、盗窃和非法开拆归侨、侨眷的邮件。
直接禁止行为
-/
def check_1d876f5b6e0a_25 : Rule := ⟨.direct, "", "", "毁弃、隐匿、盗窃和非法开拆归侨、侨眷的邮件"⟩
theorem rule_1d876f5b6e0a_25 (e : Evidence) :
    review check_1d876f5b6e0a_25 e = .conflict ↔ conflictFacts check_1d876f5b6e0a_25 e :=
  conflict_iff check_1d876f5b6e0a_25 e
example : tests check_1d876f5b6e0a_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第二十六条（节选）　用人单位招录工作人员不得对残疾人设定歧视性录用条件；
直接禁止行为
-/
def check_1b7ae0a399a8_26 : Rule := ⟨.direct, "用人单位招录工作人员", "", "对残疾人设定歧视性录用条件"⟩
theorem rule_1b7ae0a399a8_26 (e : Evidence) :
    review check_1b7ae0a399a8_26 e = .conflict ↔ conflictFacts check_1b7ae0a399a8_26 e :=
  conflict_iff check_1b7ae0a399a8_26 e
example : tests check_1b7ae0a399a8_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第十七条（节选）　经营者不得强迫消费者购买、使用商品或者接受服务；
直接禁止行为
-/
def check_daa5c4dc28a9_17 : Rule := ⟨.direct, "经营者", "", "强迫消费者购买、使用商品或者接受服务"⟩
theorem rule_daa5c4dc28a9_17 (e : Evidence) :
    review check_daa5c4dc28a9_17 e = .conflict ↔ conflictFacts check_daa5c4dc28a9_17 e :=
  conflict_iff check_daa5c4dc28a9_17 e
example : tests check_daa5c4dc28a9_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第三十二条（节选）　保险人、保险代理人和保险经纪人在保险活动中，不得有强制、欺骗、隐瞒、诱导等行为。
直接禁止行为
-/
def check_daa5c4dc28a9_32 : Rule := ⟨.direct, "保险人、保险代理人和保险经纪人在保险活动中，", "", "有强制、欺骗、隐瞒、诱导等行为"⟩
theorem rule_daa5c4dc28a9_32 (e : Evidence) :
    review check_daa5c4dc28a9_32 e = .conflict ↔ conflictFacts check_daa5c4dc28a9_32 e :=
  conflict_iff check_daa5c4dc28a9_32 e
example : tests check_daa5c4dc28a9_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十九条（节选）　禁止制造、维修、销售、随船携带、使用禁用的渔具以及不符合规格标准的渔具。
直接禁止行为
-/
def check_8324ad2d5752_39 : Rule := ⟨.direct, "", "", "制造、维修、销售、随船携带、使用禁用的渔具以及不符合规格标准的渔具"⟩
theorem rule_8324ad2d5752_39 (e : Evidence) :
    review check_8324ad2d5752_39 e = .conflict ↔ conflictFacts check_8324ad2d5752_39 e :=
  conflict_iff check_8324ad2d5752_39 e
example : tests check_8324ad2d5752_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十二条（节选）　重要的渔业港湾、渔场、苗种基地、养殖区和珍贵水生动物、水生植物保护区内，不得进行污染渔业水域和破坏渔业资源的活动。
直接禁止行为
-/
def check_8324ad2d5752_42 : Rule := ⟨.direct, "重要的渔业港湾、渔场、苗种基地、养殖区和珍贵水生动物、水生植物保护区内，", "", "进行污染渔业水域和破坏渔业资源的活动"⟩
theorem rule_8324ad2d5752_42 (e : Evidence) :
    review check_8324ad2d5752_42 e = .conflict ↔ conflictFacts check_8324ad2d5752_42 e :=
  conflict_iff check_8324ad2d5752_42 e
example : tests check_8324ad2d5752_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十六条（节选）　任何单位或者个人不得伪造、变造或者使用伪造、变造的非机动车号牌、行驶证；
直接禁止行为
-/
def check_cfc84faa2a5f_16 : Rule := ⟨.direct, "任何单位或者个人", "", "伪造、变造或者使用伪造、变造的非机动车号牌、行驶证"⟩
theorem rule_cfc84faa2a5f_16 (e : Evidence) :
    review check_cfc84faa2a5f_16 e = .conflict ↔ conflictFacts check_cfc84faa2a5f_16 e :=
  conflict_iff check_cfc84faa2a5f_16 e
example : tests check_cfc84faa2a5f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十二条（节选）　验收不合格的，道路不得交付使用。
直接禁止行为
-/
def check_cfc84faa2a5f_22 : Rule := ⟨.direct, "验收不合格的，道路", "", "交付使用"⟩
theorem rule_cfc84faa2a5f_22 (e : Evidence) :
    review check_cfc84faa2a5f_22 e = .conflict ↔ conflictFacts check_cfc84faa2a5f_22 e :=
  conflict_iff check_cfc84faa2a5f_22 e
example : tests check_cfc84faa2a5f_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十三条（节选）　放生野生动物不得危害人畜安全。
直接禁止行为
-/
def check_428e7be28098_13 : Rule := ⟨.direct, "放生野生动物", "", "危害人畜安全"⟩
theorem rule_428e7be28098_13 (e : Evidence) :
    review check_428e7be28098_13 e = .conflict ↔ conflictFacts check_428e7be28098_13 e :=
  conflict_iff check_428e7be28098_13 e
example : tests check_428e7be28098_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十条（节选）　禁止在各类出版物、广播、电影、电视、音像制品、文艺表演、社会交际和其他活动中出现侮辱、歧视少数民族、伤害民族感情的语言、文字、图像和行为。
直接禁止行为
-/
def check_1c6b2fd5b196_10 : Rule := ⟨.direct, "", "", "在各类出版物、广播、电影、电视、音像制品、文艺表演、社会交际和其他活动中出现侮辱、歧视少数民族、伤害民族感情的语言、文字、图像和行为"⟩
theorem rule_1c6b2fd5b196_10 (e : Evidence) :
    review check_1c6b2fd5b196_10 e = .conflict ↔ conflictFacts check_1c6b2fd5b196_10 e :=
  conflict_iff check_1c6b2fd5b196_10 e
example : tests check_1c6b2fd5b196_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十二条（节选）　投票站和流动票箱只接受投票，不得开箱计票。
直接禁止行为
-/
def check_0e1c11fbaba7_22 : Rule := ⟨.direct, "投票站和流动票箱只接受投票，", "", "开箱计票"⟩
theorem rule_0e1c11fbaba7_22 (e : Evidence) :
    review check_0e1c11fbaba7_22 e = .conflict ↔ conflictFacts check_0e1c11fbaba7_22 e :=
  conflict_iff check_0e1c11fbaba7_22 e
example : tests check_0e1c11fbaba7_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十八条（节选）　招标人不得在招标文件中提出与项目等级不相适应的、过高的资质要求；
直接禁止行为
-/
def check_e6718b0a6d5c_28 : Rule := ⟨.direct, "招标人", "", "在招标文件中提出与项目等级不相适应的、过高的资质要求"⟩
theorem rule_e6718b0a6d5c_28 (e : Evidence) :
    review check_e6718b0a6d5c_28 e = .conflict ↔ conflictFacts check_e6718b0a6d5c_28 e :=
  conflict_iff check_e6718b0a6d5c_28 e
example : tests check_e6718b0a6d5c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第二十一条（节选）　开展教育督导活动，不得影响被督导单位正常的教育教学秩序。
直接禁止行为
-/
def check_96bc2f7f8a28_21 : Rule := ⟨.direct, "开展教育督导活动，", "", "影响被督导单位正常的教育教学秩序"⟩
theorem rule_96bc2f7f8a28_21 (e : Evidence) :
    review check_96bc2f7f8a28_21 e = .conflict ↔ conflictFacts check_96bc2f7f8a28_21 e :=
  conflict_iff check_96bc2f7f8a28_21 e
example : tests check_96bc2f7f8a28_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十四条（节选）　文物保护单位保护范围内的土地，任何单位和个人不得非法占用。
直接禁止行为
-/
def check_a0463a945a8f_14 : Rule := ⟨.direct, "文物保护单位保护范围内的土地，任何单位和个人", "", "非法占用"⟩
theorem rule_a0463a945a8f_14 (e : Evidence) :
    review check_a0463a945a8f_14 e = .conflict ↔ conflictFacts check_a0463a945a8f_14 e :=
  conflict_iff check_a0463a945a8f_14 e
example : tests check_a0463a945a8f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十一条（节选）　国有文物收藏单位不得与非国有文物收藏单位交换馆藏文物。
直接禁止行为
-/
def check_a0463a945a8f_41 : Rule := ⟨.direct, "国有文物收藏单位", "", "与非国有文物收藏单位交换馆藏文物"⟩
theorem rule_a0463a945a8f_41 (e : Evidence) :
    review check_a0463a945a8f_41 e = .conflict ↔ conflictFacts check_a0463a945a8f_41 e :=
  conflict_iff check_a0463a945a8f_41 e
example : tests check_a0463a945a8f_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十九条（节选）　景区推行讲解员服务制度，但不得拒绝旅游团导游的讲解服务。
直接禁止行为
-/
def check_50df47bf24e8_39 : Rule := ⟨.direct, "景区推行讲解员服务制度，但", "", "拒绝旅游团导游的讲解服务"⟩
theorem rule_50df47bf24e8_39 (e : Evidence) :
    review check_50df47bf24e8_39 e = .conflict ↔ conflictFacts check_50df47bf24e8_39 e :=
  conflict_iff check_50df47bf24e8_39 e
example : tests check_50df47bf24e8_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第四十条（节选）　机关工作人员被诫勉教育、通报批评、效能告诫的，分别在一个月内、三个月内、五个月内不得参与和本职工作有关的先进评选。
直接禁止行为
-/
def check_711703063382_40 : Rule := ⟨.direct, "机关工作人员被诫勉教育、通报批评、效能告诫的，分别在一个月内、三个月内、五个月内", "", "参与和本职工作有关的先进评选"⟩
theorem rule_711703063382_40 (e : Evidence) :
    review check_711703063382_40 e = .conflict ↔ conflictFacts check_711703063382_40 e :=
  conflict_iff check_711703063382_40 e
example : tests check_711703063382_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第十七条（节选）　对村民依法直接提出的候选人或者依法确定的正式候选人，任何组织或者个人非经法定程序不得取消、调整或者变更。
直接禁止行为
-/
def check_ef70b5ebcc81_17 : Rule := ⟨.direct, "对村民依法直接提出的候选人或者依法确定的正式候选人，任何组织或者个人非经法定程序", "", "取消、调整或者变更"⟩
theorem rule_ef70b5ebcc81_17 (e : Evidence) :
    review check_ef70b5ebcc81_17 e = .conflict ↔ conflictFacts check_ef70b5ebcc81_17 e :=
  conflict_iff check_ef70b5ebcc81_17 e
example : tests check_ef70b5ebcc81_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第四条（节选）　村集体资产受法律保护，任何单位和个人不得平调、侵占、截留、挪用、私分。
直接禁止行为
-/
def check_a4e5b9f52cc8_4 : Rule := ⟨.direct, "村集体资产受法律保护，任何单位和个人", "", "平调、侵占、截留、挪用、私分"⟩
theorem rule_a4e5b9f52cc8_4 (e : Evidence) :
    review check_a4e5b9f52cc8_4 e = .conflict ↔ conflictFacts check_a4e5b9f52cc8_4 e :=
  conflict_iff check_a4e5b9f52cc8_4 e
example : tests check_a4e5b9f52cc8_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十二条（节选）　代收款物不得截留、挪用。
直接禁止行为
-/
def check_a4e5b9f52cc8_12 : Rule := ⟨.direct, "代收款物", "", "截留、挪用"⟩
theorem rule_a4e5b9f52cc8_12 (e : Evidence) :
    review check_a4e5b9f52cc8_12 e = .conflict ↔ conflictFacts check_a4e5b9f52cc8_12 e :=
  conflict_iff check_a4e5b9f52cc8_12 e
example : tests check_a4e5b9f52cc8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十一条（节选）　会计人员与出纳人员不得相互兼职。
直接禁止行为
-/
def check_a4e5b9f52cc8_21 : Rule := ⟨.direct, "会计人员与出纳人员", "", "相互兼职"⟩
theorem rule_a4e5b9f52cc8_21 (e : Evidence) :
    review check_a4e5b9f52cc8_21 e = .conflict ↔ conflictFacts check_a4e5b9f52cc8_21 e :=
  conflict_iff check_a4e5b9f52cc8_21 e
example : tests check_a4e5b9f52cc8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第二十二条（节选）　村集体主要负责人及其近亲属不得担任本村集体的财会人员。
直接禁止行为
-/
def check_a4e5b9f52cc8_22 : Rule := ⟨.direct, "村集体主要负责人及其近亲属", "", "担任本村集体的财会人员"⟩
theorem rule_a4e5b9f52cc8_22 (e : Evidence) :
    review check_a4e5b9f52cc8_22 e = .conflict ↔ conflictFacts check_a4e5b9f52cc8_22 e :=
  conflict_iff check_a4e5b9f52cc8_22 e
example : tests check_a4e5b9f52cc8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第十六条（节选）　预告登记后，农村集体经济组织不得再发包该集体林地。
直接禁止行为
-/
def check_b1c0ba6a5e92_16 : Rule := ⟨.direct, "预告登记后，农村集体经济组织", "", "再发包该集体林地"⟩
theorem rule_b1c0ba6a5e92_16 (e : Evidence) :
    review check_b1c0ba6a5e92_16 e = .conflict ↔ conflictFacts check_b1c0ba6a5e92_16 e :=
  conflict_iff check_b1c0ba6a5e92_16 e
example : tests check_b1c0ba6a5e92_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第二十七条（节选）　禁止在保护区的核心区野外用火。
直接禁止行为
-/
def check_8c2a5e439b99_27 : Rule := ⟨.direct, "", "", "在保护区的核心区野外用火"⟩
theorem rule_8c2a5e439b99_27 (e : Evidence) :
    review check_8c2a5e439b99_27 e = .conflict ↔ conflictFacts check_8c2a5e439b99_27 e :=
  conflict_iff check_8c2a5e439b99_27 e
example : tests check_8c2a5e439b99_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十一条（节选）　禁止在保护区上游的水体排放污染物。
直接禁止行为
-/
def check_8c2a5e439b99_31 : Rule := ⟨.direct, "", "", "在保护区上游的水体排放污染物"⟩
theorem rule_8c2a5e439b99_31 (e : Evidence) :
    review check_8c2a5e439b99_31 e = .conflict ↔ conflictFacts check_8c2a5e439b99_31 e :=
  conflict_iff check_8c2a5e439b99_31 e
example : tests check_8c2a5e439b99_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十五条（节选）　禁止毁林筑坟或者在封山育林区内挖笋、采脂、采石、挖土、砍柴、放牧。
直接禁止行为
-/
def check_16e65e9f344c_15 : Rule := ⟨.direct, "", "", "毁林筑坟或者在封山育林区内挖笋、采脂、采石、挖土、砍柴、放牧"⟩
theorem rule_16e65e9f344c_15 (e : Evidence) :
    review check_16e65e9f344c_15 e = .conflict ↔ conflictFacts check_16e65e9f344c_15 e :=
  conflict_iff check_16e65e9f344c_15 e
example : tests check_16e65e9f344c_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第十六条（节选）　森林防火期内，禁止在森林防火区野外用火。
直接禁止行为
-/
def check_7241dc953955_16 : Rule := ⟨.direct, "森林防火期内，", "", "在森林防火区野外用火"⟩
theorem rule_7241dc953955_16 (e : Evidence) :
    review check_7241dc953955_16 e = .conflict ↔ conflictFacts check_7241dc953955_16 e :=
  conflict_iff check_7241dc953955_16 e
example : tests check_7241dc953955_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十四条（节选）　在武夷山世界遗产保护范围内，禁止建设可能污染环境的项目和开设破坏世界遗产的各类表演、竞技、航空游览及其他项目。
直接禁止行为
-/
def check_0bc4ca759e9e_14 : Rule := ⟨.direct, "在武夷山世界遗产保护范围内，", "", "建设可能污染环境的项目和开设破坏世界遗产的各类表演、竞技、航空游览及其他项目"⟩
theorem rule_0bc4ca759e9e_14 (e : Evidence) :
    review check_0bc4ca759e9e_14 e = .conflict ↔ conflictFacts check_0bc4ca759e9e_14 e :=
  conflict_iff check_0bc4ca759e9e_14 e
example : tests check_0bc4ca759e9e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十五条（节选）　严格保护古树名木，禁止砍伐、移植。
直接禁止行为
-/
def check_0bc4ca759e9e_25 : Rule := ⟨.direct, "严格保护古树名木，", "", "砍伐、移植"⟩
theorem rule_0bc4ca759e9e_25 (e : Evidence) :
    review check_0bc4ca759e9e_25 e = .conflict ↔ conflictFacts check_0bc4ca759e9e_25 e :=
  conflict_iff check_0bc4ca759e9e_25 e
example : tests check_0bc4ca759e9e_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第二十九条（节选）　在自然保护区和特别保护地带，禁止载重量十吨以上的车辆通行。
直接禁止行为
-/
def check_0bc4ca759e9e_29 : Rule := ⟨.direct, "在自然保护区和特别保护地带，", "", "载重量十吨以上的车辆通行"⟩
theorem rule_0bc4ca759e9e_29 (e : Evidence) :
    review check_0bc4ca759e9e_29 e = .conflict ↔ conflictFacts check_0bc4ca759e9e_29 e :=
  conflict_iff check_0bc4ca759e9e_29 e
example : tests check_0bc4ca759e9e_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第三十一条（节选）　在九曲溪干流及上游主要支流两岸，禁止山地开发、采石、采矿、取土等破坏地表、地貌的活动。
直接禁止行为
-/
def check_0bc4ca759e9e_31 : Rule := ⟨.direct, "在九曲溪干流及上游主要支流两岸，", "", "山地开发、采石、采矿、取土等破坏地表、地貌的活动"⟩
theorem rule_0bc4ca759e9e_31 (e : Evidence) :
    review check_0bc4ca759e9e_31 e = .conflict ↔ conflictFacts check_0bc4ca759e9e_31 e :=
  conflict_iff check_0bc4ca759e9e_31 e
example : tests check_0bc4ca759e9e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第二十一条（节选）　禁止在气候可行性论证活动中伪造气象资料或者其他原始资料、出具虚假论证报告。
直接禁止行为
-/
def check_2f2ccac6d2cf_21 : Rule := ⟨.direct, "", "", "在气候可行性论证活动中伪造气象资料或者其他原始资料、出具虚假论证报告"⟩
theorem rule_2f2ccac6d2cf_21 (e : Evidence) :
    review check_2f2ccac6d2cf_21 e = .conflict ↔ conflictFacts check_2f2ccac6d2cf_21 e :=
  conflict_iff check_2f2ccac6d2cf_21 e
example : tests check_2f2ccac6d2cf_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十二条（节选）　气象无线电专用频率和信道受国家保护，任何组织或者个人不得挤占和干扰。
直接禁止行为
-/
def check_3ff2f7382de5_12 : Rule := ⟨.direct, "气象无线电专用频率和信道受国家保护，任何组织或者个人", "", "挤占和干扰"⟩
theorem rule_3ff2f7382de5_12 (e : Evidence) :
    review check_3ff2f7382de5_12 e = .conflict ↔ conflictFacts check_3ff2f7382de5_12 e :=
  conflict_iff check_3ff2f7382de5_12 e
example : tests check_3ff2f7382de5_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十四条（节选）　禁止其他组织或者个人以任何方式向社会发布。
直接禁止行为
-/
def check_3ff2f7382de5_14 : Rule := ⟨.direct, "", "", "其他组织或者个人以任何方式向社会发布"⟩
theorem rule_3ff2f7382de5_14 (e : Evidence) :
    review check_3ff2f7382de5_14 e = .conflict ↔ conflictFacts check_3ff2f7382de5_14 e :=
  conflict_iff check_3ff2f7382de5_14 e
example : tests check_3ff2f7382de5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十七条（节选）　禁止全坡面开垦、顺坡开垦耕种等不合理的开发生产活动。
直接禁止行为
-/
def check_2b2492101078_17 : Rule := ⟨.direct, "", "", "全坡面开垦、顺坡开垦耕种等不合理的开发生产活动"⟩
theorem rule_2b2492101078_17 (e : Evidence) :
    review check_2b2492101078_17 e = .conflict ↔ conflictFacts check_2b2492101078_17 e :=
  conflict_iff check_2b2492101078_17 e
example : tests check_2b2492101078_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三十四条（节选）　在重点流域干流、一级支流沿岸一重山范围内以及饮用水水源保护区等重要生态区域，禁止开采矿产；
直接禁止行为
-/
def check_b68f96ee18c7_34 : Rule := ⟨.direct, "在重点流域干流、一级支流沿岸一重山范围内以及饮用水水源保护区等重要生态区域，", "", "开采矿产"⟩
theorem rule_b68f96ee18c7_34 (e : Evidence) :
    review check_b68f96ee18c7_34 e = .conflict ↔ conflictFacts check_b68f96ee18c7_34 e :=
  conflict_iff check_b68f96ee18c7_34 e
example : tests check_b68f96ee18c7_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c121726aeb
原文节选
第三十二条（节选）　任何单位和个人不得侵占或者毁坏堤防、护岸、防汛、水文监测、水文地质监测、调水管网等工程设施；
直接禁止行为
-/
def check_2cd644869775_32 : Rule := ⟨.direct, "任何单位和个人", "", "侵占或者毁坏堤防、护岸、防汛、水文监测、水文地质监测、调水管网等工程设施"⟩
theorem rule_2cd644869775_32 (e : Evidence) :
    review check_2cd644869775_32 e = .conflict ↔ conflictFacts check_2cd644869775_32 e :=
  conflict_iff check_2cd644869775_32 e
example : tests check_2cd644869775_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十四条（节选）　禁止在河道内顺河修建桥梁。
直接禁止行为
-/
def check_798fa7fb70fa_34 : Rule := ⟨.direct, "", "", "在河道内顺河修建桥梁"⟩
theorem rule_798fa7fb70fa_34 (e : Evidence) :
    review check_798fa7fb70fa_34 e = .conflict ↔ conflictFacts check_798fa7fb70fa_34 e :=
  conflict_iff check_798fa7fb70fa_34 e
example : tests check_798fa7fb70fa_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十六条（节选）　不得单方面申报桥梁、码头等涉河建设项目。
直接禁止行为
-/
def check_798fa7fb70fa_36 : Rule := ⟨.direct, "", "", "单方面申报桥梁、码头等涉河建设项目"⟩
theorem rule_798fa7fb70fa_36 (e : Evidence) :
    review check_798fa7fb70fa_36 e = .conflict ↔ conflictFacts check_798fa7fb70fa_36 e :=
  conflict_iff check_798fa7fb70fa_36 e
example : tests check_798fa7fb70fa_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第三十八条（节选）　河道采砂作业不得危害水工程安全和航运安全。
直接禁止行为
-/
def check_798fa7fb70fa_38 : Rule := ⟨.direct, "河道采砂作业", "", "危害水工程安全和航运安全"⟩
theorem rule_798fa7fb70fa_38 (e : Evidence) :
    review check_798fa7fb70fa_38 e = .conflict ↔ conflictFacts check_798fa7fb70fa_38 e :=
  conflict_iff check_798fa7fb70fa_38 e
example : tests check_798fa7fb70fa_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第十九条（节选）　对货物运输车辆进行超限超载检测，不得收取检测费用。
直接禁止行为
-/
def check_a068e8f87dec_19 : Rule := ⟨.direct, "对货物运输车辆进行超限超载检测，", "", "收取检测费用"⟩
theorem rule_a068e8f87dec_19 (e : Evidence) :
    review check_a068e8f87dec_19 e = .conflict ↔ conflictFacts check_a068e8f87dec_19 e :=
  conflict_iff check_a068e8f87dec_19 e
example : tests check_a068e8f87dec_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十条（节选）　因违法超限运输被吊销车辆营运证、道路运输经营许可证的，货物运输车辆、道路运输企业自吊销之日起一年内不得申领相关证件。
直接禁止行为
-/
def check_a068e8f87dec_40 : Rule := ⟨.direct, "因违法超限运输被吊销车辆营运证、道路运输经营许可证的，货物运输车辆、道路运输企业自吊销之日起一年内", "", "申领相关证件"⟩
theorem rule_a068e8f87dec_40 (e : Evidence) :
    review check_a068e8f87dec_40 e = .conflict ↔ conflictFacts check_a068e8f87dec_40 e :=
  conflict_iff check_a068e8f87dec_40 e
example : tests check_a068e8f87dec_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第十六条（节选）　禁止在防护林内实施筑坟、挖塘、采集植被或者矿物以及其他违反法律、法规规定的行为。
直接禁止行为
-/
def check_dadd7591e1dd_16 : Rule := ⟨.direct, "", "", "在防护林内实施筑坟、挖塘、采集植被或者矿物以及其他违反法律、法规规定的行为"⟩
theorem rule_dadd7591e1dd_16 (e : Evidence) :
    review check_dadd7591e1dd_16 e = .conflict ↔ conflictFacts check_dadd7591e1dd_16 e :=
  conflict_iff check_dadd7591e1dd_16 e
example : tests check_dadd7591e1dd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第十六条（节选）　水产养殖证不得涂改、买卖。
直接禁止行为
-/
def check_c9b5488f0aca_16 : Rule := ⟨.direct, "水产养殖证", "", "涂改、买卖"⟩
theorem rule_c9b5488f0aca_16 (e : Evidence) :
    review check_c9b5488f0aca_16 e = .conflict ↔ conflictFacts check_c9b5488f0aca_16 e :=
  conflict_iff check_c9b5488f0aca_16 e
example : tests check_c9b5488f0aca_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第三十九条（节选）　国家秘密地图和内部地图不得以任何形式公开出版、发行、销售、登载和展示。
直接禁止行为
-/
def check_5ca802163610_39 : Rule := ⟨.direct, "国家秘密地图和内部地图", "", "以任何形式公开出版、发行、销售、登载和展示"⟩
theorem rule_5ca802163610_39 (e : Evidence) :
    review check_5ca802163610_39 e = .conflict ↔ conflictFacts check_5ca802163610_39 e :=
  conflict_iff check_5ca802163610_39 e
example : tests check_5ca802163610_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十一条（节选）　海岸带范围内纳入生态保护红线的区域禁止实施围海填海；
直接禁止行为
-/
def check_f2574a4b8563_21 : Rule := ⟨.direct, "海岸带范围内纳入生态保护红线的区域", "", "实施围海填海"⟩
theorem rule_f2574a4b8563_21 (e : Evidence) :
    review check_f2574a4b8563_21 e = .conflict ↔ conflictFacts check_f2574a4b8563_21 e :=
  conflict_iff check_f2574a4b8563_21 e
example : tests check_f2574a4b8563_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十二条（节选）　海岸带工程项目及围海填海项目不得使用污染环境和影响生态的填充物。
直接禁止行为
-/
def check_f2574a4b8563_32 : Rule := ⟨.direct, "海岸带工程项目及围海填海项目", "", "使用污染环境和影响生态的填充物"⟩
theorem rule_f2574a4b8563_32 (e : Evidence) :
    review check_f2574a4b8563_32 e = .conflict ↔ conflictFacts check_f2574a4b8563_32 e :=
  conflict_iff check_f2574a4b8563_32 e
example : tests check_f2574a4b8563_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十六条（节选）　本省沿海范围内禁止无船名船号或者船舶识别牌号、无船舶证书、无船籍港的各类船舶航行、停泊和作业。
直接禁止行为
-/
def check_2a297d8fe7c6_26 : Rule := ⟨.direct, "本省沿海范围内", "", "无船名船号或者船舶识别牌号、无船舶证书、无船籍港的各类船舶航行、停泊和作业"⟩
theorem rule_2a297d8fe7c6_26 (e : Evidence) :
    review check_2a297d8fe7c6_26 e = .conflict ↔ conflictFacts check_2a297d8fe7c6_26 e :=
  conflict_iff check_2a297d8fe7c6_26 e
example : tests check_2a297d8fe7c6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十条（节选）　禁止在公共门厅、疏散通道、安全出口、楼梯间、地下汽车停车位停放电动自行车和电动摩托车。
直接禁止行为
-/
def check_ef8e53219b83_30 : Rule := ⟨.direct, "", "", "在公共门厅、疏散通道、安全出口、楼梯间、地下汽车停车位停放电动自行车和电动摩托车"⟩
theorem rule_ef8e53219b83_30 (e : Evidence) :
    review check_ef8e53219b83_30 e = .conflict ↔ conflictFacts check_ef8e53219b83_30 e :=
  conflict_iff check_ef8e53219b83_30 e
example : tests check_ef8e53219b83_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十三条（节选）　港口经营人不得实施垄断行为。
直接禁止行为
-/
def check_5ab1fd097ab2_23 : Rule := ⟨.direct, "港口经营人", "", "实施垄断行为"⟩
theorem rule_5ab1fd097ab2_23 (e : Evidence) :
    review check_5ab1fd097ab2_23 e = .conflict ↔ conflictFacts check_5ab1fd097ab2_23 e :=
  conflict_iff check_5ab1fd097ab2_23 e
example : tests check_5ab1fd097ab2_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十四条（节选）　任何单位和个人无正当理由不得阻碍经依法批准的燃气设施建设工程施工。
直接禁止行为
-/
def check_1289ae3a3fe4_14 : Rule := ⟨.direct, "任何单位和个人无正当理由", "", "阻碍经依法批准的燃气设施建设工程施工"⟩
theorem rule_1289ae3a3fe4_14 (e : Evidence) :
    review check_1289ae3a3fe4_14 e = .conflict ↔ conflictFacts check_1289ae3a3fe4_14 e :=
  conflict_iff check_1289ae3a3fe4_14 e
example : tests check_1289ae3a3fe4_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十七条（节选）　市区内任何单位和个人未经有关部门批准，禁止饲养家禽、家畜。
须事先取得批准
-/
def check_25d68d00f837_17 : Rule := ⟨.prior .approval, "市区内任何单位和个人未经有关部门批准，", "未经有关部门批准", "饲养家禽、家畜"⟩
theorem rule_25d68d00f837_17 (e : Evidence) :
    review check_25d68d00f837_17 e = .conflict ↔ conflictFacts check_25d68d00f837_17 e :=
  conflict_iff check_25d68d00f837_17 e
example : tests check_25d68d00f837_17 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十八条（节选）　小型牲畜屠宰点屠宰的牲畜产品不得在供应区域范围以外销售。
直接禁止行为
-/
def check_f61940fa982d_18 : Rule := ⟨.direct, "小型牲畜屠宰点屠宰的牲畜产品", "", "在供应区域范围以外销售"⟩
theorem rule_f61940fa982d_18 (e : Evidence) :
    review check_f61940fa982d_18 e = .conflict ↔ conflictFacts check_f61940fa982d_18 e :=
  conflict_iff check_f61940fa982d_18 e
example : tests check_f61940fa982d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十一条（节选）　禁止牲畜定点屠宰场点以及其他任何单位和个人对牲畜、牲畜产品注水或者注入其他物质。
直接禁止行为
-/
def check_f61940fa982d_31 : Rule := ⟨.direct, "", "", "牲畜定点屠宰场点以及其他任何单位和个人对牲畜、牲畜产品注水或者注入其他物质"⟩
theorem rule_f61940fa982d_31 (e : Evidence) :
    review check_f61940fa982d_31 e = .conflict ↔ conflictFacts check_f61940fa982d_31 e :=
  conflict_iff check_f61940fa982d_31 e
example : tests check_f61940fa982d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第三十二条（节选）　禁止为对牲畜、牲畜产品注水或者注入其他物质的单位和个人提供场所。
直接禁止行为
-/
def check_f61940fa982d_32 : Rule := ⟨.direct, "", "", "为对牲畜、牲畜产品注水或者注入其他物质的单位和个人提供场所"⟩
theorem rule_f61940fa982d_32 (e : Evidence) :
    review check_f61940fa982d_32 e = .conflict ↔ conflictFacts check_f61940fa982d_32 e :=
  conflict_iff check_f61940fa982d_32 e
example : tests check_f61940fa982d_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第五十三条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事牲畜屠宰管理活动。
直接禁止行为
-/
def check_f61940fa982d_53 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事牲畜屠宰管理活动"⟩
theorem rule_f61940fa982d_53 (e : Evidence) :
    review check_f61940fa982d_53 e = .conflict ↔ conflictFacts check_f61940fa982d_53 e :=
  conflict_iff check_f61940fa982d_53 e
example : tests check_f61940fa982d_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第二十七条（节选）　任何单位或者个人不得擅自改动或者迁移他人的电信线路及其他电信设施；
擅自行为限制
-/
def check_fdf5f53d1ffe_27 : Rule := ⟨.unilateral, "任何单位或者个人", "擅自", "改动或者迁移他人的电信线路及其他电信设施"⟩
theorem rule_fdf5f53d1ffe_27 (e : Evidence) :
    review check_fdf5f53d1ffe_27 e = .conflict ↔ conflictFacts check_fdf5f53d1ffe_27 e :=
  conflict_iff check_fdf5f53d1ffe_27 e
example : tests check_fdf5f53d1ffe_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十六条（节选）　建设架空电力线路不得跨越储存易燃、易爆物品仓库的区域。
直接禁止行为
-/
def check_e3195043a382_16 : Rule := ⟨.direct, "建设架空电力线路", "", "跨越储存易燃、易爆物品仓库的区域"⟩
theorem rule_e3195043a382_16 (e : Evidence) :
    review check_e3195043a382_16 e = .conflict ↔ conflictFacts check_e3195043a382_16 e :=
  conflict_iff check_e3195043a382_16 e
example : tests check_e3195043a382_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十四条（节选）　禁止将报废电梯的零部件用于电梯的制造、安装、改造、修理和维护保养。
直接禁止行为
-/
def check_28cf3d04b0e9_14 : Rule := ⟨.direct, "", "", "将报废电梯的零部件用于电梯的制造、安装、改造、修理和维护保养"⟩
theorem rule_28cf3d04b0e9_14 (e : Evidence) :
    review check_28cf3d04b0e9_14 e = .conflict ↔ conflictFacts check_28cf3d04b0e9_14 e :=
  conflict_iff check_28cf3d04b0e9_14 e
example : tests check_28cf3d04b0e9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第三十六条（节选）　禁止采取破坏性开采方法开采矿产资源。
直接禁止行为
-/
def check_db10386e0afb_36 : Rule := ⟨.direct, "", "", "采取破坏性开采方法开采矿产资源"⟩
theorem rule_db10386e0afb_36 (e : Evidence) :
    review check_db10386e0afb_36 e = .conflict ↔ conflictFacts check_db10386e0afb_36 e :=
  conflict_iff check_db10386e0afb_36 e
example : tests check_db10386e0afb_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省第九届人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc51df3d50
原文节选
第十条（节选）　常务委员会组成人员在审议议案和视察检查活动中要公正廉洁，不得牟取不正当利益。
直接禁止行为
-/
def check_8230a356aaac_10 : Rule := ⟨.direct, "常务委员会组成人员在审议议案和视察检查活动中要公正廉洁，", "", "牟取不正当利益"⟩
theorem rule_8230a356aaac_10 (e : Evidence) :
    review check_8230a356aaac_10 e = .conflict ↔ conflictFacts check_8230a356aaac_10 e :=
  conflict_iff check_8230a356aaac_10 e
example : tests check_8230a356aaac_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十八条（节选）　捐赠资金不得用于红十字会机构及其在编人员的经费支出。
直接禁止行为
-/
def check_73a95ddf73e6_18 : Rule := ⟨.direct, "捐赠资金", "", "用于红十字会机构及其在编人员的经费支出"⟩
theorem rule_73a95ddf73e6_18 (e : Evidence) :
    review check_73a95ddf73e6_18 e = .conflict ↔ conflictFacts check_73a95ddf73e6_18 e :=
  conflict_iff check_73a95ddf73e6_18 e
example : tests check_73a95ddf73e6_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第二十五条（节选）　禁止歪曲、贬损、丑化红色文化遗存。
直接禁止行为
-/
def check_3e274fecfd86_25 : Rule := ⟨.direct, "", "", "歪曲、贬损、丑化红色文化遗存"⟩
theorem rule_3e274fecfd86_25 (e : Evidence) :
    review check_3e274fecfd86_25 e = .conflict ↔ conflictFacts check_3e274fecfd86_25 e :=
  conflict_iff check_3e274fecfd86_25 e
example : tests check_3e274fecfd86_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十三条（节选）　不得要求老年人承担力不能及或者有损健康的劳动。
直接禁止行为
-/
def check_852b3b54a213_13 : Rule := ⟨.direct, "", "", "要求老年人承担力不能及或者有损健康的劳动"⟩
theorem rule_852b3b54a213_13 (e : Evidence) :
    review check_852b3b54a213_13 e = .conflict ↔ conflictFacts check_852b3b54a213_13 e :=
  conflict_iff check_852b3b54a213_13 e
example : tests check_852b3b54a213_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十六条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚以及婚后的生活。
直接禁止行为
-/
def check_852b3b54a213_16 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚以及婚后的生活"⟩
theorem rule_852b3b54a213_16 (e : Evidence) :
    review check_852b3b54a213_16 e = .conflict ↔ conflictFacts check_852b3b54a213_16 e :=
  conflict_iff check_852b3b54a213_16 e
example : tests check_852b3b54a213_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第四条（节选）　航道、航道设施以及与通航有关的设施受国家保护，任何单位和个人不得侵害和破坏。
直接禁止行为
-/
def check_8279be21f511_4 : Rule := ⟨.direct, "航道、航道设施以及与通航有关的设施受国家保护，任何单位和个人", "", "侵害和破坏"⟩
theorem rule_8279be21f511_4 (e : Evidence) :
    review check_8279be21f511_4 e = .conflict ↔ conflictFacts check_8279be21f511_4 e :=
  conflict_iff check_8279be21f511_4 e
example : tests check_8279be21f511_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十三条（节选）　禁止超越权限审批或者设立行政事业性收费项目；
直接禁止行为
-/
def check_f3d71c1a3787_13 : Rule := ⟨.direct, "", "", "超越权限审批或者设立行政事业性收费项目"⟩
theorem rule_f3d71c1a3787_13 (e : Evidence) :
    review check_f3d71c1a3787_13 e = .conflict ↔ conflictFacts check_f3d71c1a3787_13 e :=
  conflict_iff check_f3d71c1a3787_13 e
example : tests check_f3d71c1a3787_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第八条（节选）　行政执法机关及其行政执法人员依法实施的行政执法行为受法律保护，任何单位和个人不得干预、拒绝或者阻碍。
直接禁止行为
-/
def check_10af3cef6da8_8 : Rule := ⟨.direct, "行政执法机关及其行政执法人员依法实施的行政执法行为受法律保护，任何单位和个人", "", "干预、拒绝或者阻碍"⟩
theorem rule_10af3cef6da8_8 (e : Evidence) :
    review check_10af3cef6da8_8 e = .conflict ↔ conflictFacts check_10af3cef6da8_8 e :=
  conflict_iff check_10af3cef6da8_8 e
example : tests check_10af3cef6da8_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第十九条（节选）　受委托机关或者组织不得将受委托的行政执法职权再委托给其他行政执法机关、组织或者个人。
直接禁止行为
-/
def check_10af3cef6da8_19 : Rule := ⟨.direct, "受委托机关或者组织", "", "将受委托的行政执法职权再委托给其他行政执法机关、组织或者个人"⟩
theorem rule_10af3cef6da8_19 (e : Evidence) :
    review check_10af3cef6da8_19 e = .conflict ↔ conflictFacts check_10af3cef6da8_19 e :=
  conflict_iff check_10af3cef6da8_19 e
example : tests check_10af3cef6da8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第四十条（节选）　不得将所受理的运输业务交给没有合法资格的承运人承运；
直接禁止行为
-/
def check_5a4237eca946_40 : Rule := ⟨.direct, "", "", "将所受理的运输业务交给没有合法资格的承运人承运"⟩
theorem rule_5a4237eca946_40 (e : Evidence) :
    review check_5a4237eca946_40 e = .conflict ↔ conflictFacts check_5a4237eca946_40 e :=
  conflict_iff check_5a4237eca946_40 e
example : tests check_5a4237eca946_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第三条（节选）　禁止买卖遗体、器官。
直接禁止行为
-/
def check_4c08378a8bc7_3 : Rule := ⟨.direct, "", "", "买卖遗体、器官"⟩
theorem rule_4c08378a8bc7_3 (e : Evidence) :
    review check_4c08378a8bc7_3 e = .conflict ↔ conflictFacts check_4c08378a8bc7_3 e :=
  conflict_iff check_4c08378a8bc7_3 e
example : tests check_4c08378a8bc7_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第七条（节选）　禁止采用严重损害海蚌资源的采捕工具和采捕方式采捕海蚌。
直接禁止行为
-/
def check_fe853cffe6c2_7 : Rule := ⟨.direct, "", "", "采用严重损害海蚌资源的采捕工具和采捕方式采捕海蚌"⟩
theorem rule_fe853cffe6c2_7 (e : Evidence) :
    review check_fe853cffe6c2_7 e = .conflict ↔ conflictFacts check_fe853cffe6c2_7 e :=
  conflict_iff check_fe853cffe6c2_7 e
example : tests check_fe853cffe6c2_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第八条（节选）　在禁捕期内禁止采捕海蚌和从事各种有碍海蚌增殖的活动。
直接禁止行为
-/
def check_fe853cffe6c2_8 : Rule := ⟨.direct, "在禁捕期内", "", "采捕海蚌和从事各种有碍海蚌增殖的活动"⟩
theorem rule_fe853cffe6c2_8 (e : Evidence) :
    review check_fe853cffe6c2_8 e = .conflict ↔ conflictFacts check_fe853cffe6c2_8 e :=
  conflict_iff check_fe853cffe6c2_8 e
example : tests check_fe853cffe6c2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省长乐海蚌资源增殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811fd6f5284
原文节选
第十条（节选）　禁止向保护区排放污染物、倾倒废弃物。
直接禁止行为
-/
def check_fe853cffe6c2_10 : Rule := ⟨.direct, "", "", "向保护区排放污染物、倾倒废弃物"⟩
theorem rule_fe853cffe6c2_10 (e : Evidence) :
    review check_fe853cffe6c2_10 e = .conflict ↔ conflictFacts check_fe853cffe6c2_10 e :=
  conflict_iff check_fe853cffe6c2_10 e
example : tests check_fe853cffe6c2_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十四条（节选）　禁止在闽江、九龙江流域开放水域投放外来物种种质资源。
直接禁止行为
-/
def check_c69bb6a47609_24 : Rule := ⟨.direct, "", "", "在闽江、九龙江流域开放水域投放外来物种种质资源"⟩
theorem rule_c69bb6a47609_24 (e : Evidence) :
    review check_c69bb6a47609_24 e = .conflict ↔ conflictFacts check_c69bb6a47609_24 e :=
  conflict_iff check_c69bb6a47609_24 e
example : tests check_c69bb6a47609_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第二十九条（节选）　禁止在闽江、九龙江流域河道管理范围内倾倒、填埋、堆放、贮存、弃置固体废物。
直接禁止行为
-/
def check_c69bb6a47609_29 : Rule := ⟨.direct, "", "", "在闽江、九龙江流域河道管理范围内倾倒、填埋、堆放、贮存、弃置固体废物"⟩
theorem rule_c69bb6a47609_29 (e : Evidence) :
    review check_c69bb6a47609_29 e = .conflict ↔ conflictFacts check_c69bb6a47609_29 e :=
  conflict_iff check_c69bb6a47609_29 e
example : tests check_c69bb6a47609_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十三条（节选）　不得以人工修复工程等名义破坏或者严重影响生态系统。
直接禁止行为
-/
def check_c69bb6a47609_33 : Rule := ⟨.direct, "", "", "以人工修复工程等名义破坏或者严重影响生态系统"⟩
theorem rule_c69bb6a47609_33 (e : Evidence) :
    review check_c69bb6a47609_33 e = .conflict ↔ conflictFacts check_c69bb6a47609_33 e :=
  conflict_iff check_c69bb6a47609_33 e
example : tests check_c69bb6a47609_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十四条（节选）　禁止违法利用、占用闽江、九龙江流域岸线。
直接禁止行为
-/
def check_c69bb6a47609_34 : Rule := ⟨.direct, "", "", "违法利用、占用闽江、九龙江流域岸线"⟩
theorem rule_c69bb6a47609_34 (e : Evidence) :
    review check_c69bb6a47609_34 e = .conflict ↔ conflictFacts check_c69bb6a47609_34 e :=
  conflict_iff check_c69bb6a47609_34 e
example : tests check_c69bb6a47609_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第三十五条（节选）　禁止将生态公益林中的乔木林、灌木林改造或者变相改造成竹林、经济林。
直接禁止行为
-/
def check_c69bb6a47609_35 : Rule := ⟨.direct, "", "", "将生态公益林中的乔木林、灌木林改造或者变相改造成竹林、经济林"⟩
theorem rule_c69bb6a47609_35 (e : Evidence) :
    review check_c69bb6a47609_35 e = .conflict ↔ conflictFacts check_c69bb6a47609_35 e :=
  conflict_iff check_c69bb6a47609_35 e
example : tests check_c69bb6a47609_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十三条（节选）　禁止在河道管理范围内建设妨碍行洪的建筑物、构筑物。
直接禁止行为
-/
def check_f0948cd3f72e_23 : Rule := ⟨.direct, "", "", "在河道管理范围内建设妨碍行洪的建筑物、构筑物"⟩
theorem rule_f0948cd3f72e_23 (e : Evidence) :
    review check_f0948cd3f72e_23 e = .conflict ↔ conflictFacts check_f0948cd3f72e_23 e :=
  conflict_iff check_f0948cd3f72e_23 e
example : tests check_f0948cd3f72e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十六条（节选）　禁止伪造、涂改或者买卖、出租、出借或者以其他方式转让河道采砂许可证。
直接禁止行为
-/
def check_f0948cd3f72e_26 : Rule := ⟨.direct, "", "", "伪造、涂改或者买卖、出租、出借或者以其他方式转让河道采砂许可证"⟩
theorem rule_f0948cd3f72e_26 (e : Evidence) :
    review check_f0948cd3f72e_26 e = .conflict ↔ conflictFacts check_f0948cd3f72e_26 e :=
  conflict_iff check_f0948cd3f72e_26 e
example : tests check_f0948cd3f72e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十三条（节选）　县级以上人大常委会不得违法违规为本级人民政府及其部门举债融资作出提供担保或者偿还承诺的决议、决定。
直接禁止行为
-/
def check_d4eef2272051_43 : Rule := ⟨.direct, "县级以上人大常委会", "", "违法违规为本级人民政府及其部门举债融资作出提供担保或者偿还承诺的决议、决定"⟩
theorem rule_d4eef2272051_43 (e : Evidence) :
    review check_d4eef2272051_43 e = .conflict ↔ conflictFacts check_d4eef2272051_43 e :=
  conflict_iff check_d4eef2272051_43 e
example : tests check_d4eef2272051_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十九条（节选）　餐饮服务提供者不得使用不合格或者超过使用期的集中消毒餐具、饮具。
直接禁止行为
-/
def check_13c31f72871c_29 : Rule := ⟨.direct, "餐饮服务提供者", "", "使用不合格或者超过使用期的集中消毒餐具、饮具"⟩
theorem rule_13c31f72871c_29 (e : Evidence) :
    review check_13c31f72871c_29 e = .conflict ↔ conflictFacts check_13c31f72871c_29 e :=
  conflict_iff check_13c31f72871c_29 e
example : tests check_13c31f72871c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五十五条（节选）　登记证书不得转让、涂改、出借、出租、伪造。
直接禁止行为
-/
def check_13c31f72871c_55 : Rule := ⟨.direct, "登记证书", "", "转让、涂改、出借、出租、伪造"⟩
theorem rule_13c31f72871c_55 (e : Evidence) :
    review check_13c31f72871c_55 e = .conflict ↔ conflictFacts check_13c31f72871c_55 e :=
  conflict_iff check_13c31f72871c_55 e
example : tests check_13c31f72871c_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第五十六条（节选）　食品生产加工小作坊不得接受其他生产经营者委托生产加工食品。
直接禁止行为
-/
def check_13c31f72871c_56 : Rule := ⟨.direct, "食品生产加工小作坊", "", "接受其他生产经营者委托生产加工食品"⟩
theorem rule_13c31f72871c_56 (e : Evidence) :
    review check_13c31f72871c_56 e = .conflict ↔ conflictFacts check_13c31f72871c_56 e :=
  conflict_iff check_13c31f72871c_56 e
example : tests check_13c31f72871c_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六十八条（节选）　登记证书不得转让、涂改、出借、出租、伪造。
直接禁止行为
-/
def check_13c31f72871c_68 : Rule := ⟨.direct, "登记证书", "", "转让、涂改、出借、出租、伪造"⟩
theorem rule_13c31f72871c_68 (e : Evidence) :
    review check_13c31f72871c_68 e = .conflict ↔ conflictFacts check_13c31f72871c_68 e :=
  conflict_iff check_13c31f72871c_68 e
example : tests check_13c31f72871c_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
