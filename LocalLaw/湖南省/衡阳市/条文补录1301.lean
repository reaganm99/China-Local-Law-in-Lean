import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第二十一条（节选）　在城区主干道两侧和居民小区内不得从事喷漆、切割、电焊、粉尘原料制品加工等产生有毒有害气体及噪音的经营活动。
直接禁止行为
-/
def check_9713ae27cae4_21 : Rule := ⟨.direct, "在城区主干道两侧和居民小区内", "", "从事喷漆、切割、电焊、粉尘原料制品加工等产生有毒有害气体及噪音的经营活动"⟩
theorem rule_9713ae27cae4_21 (e : Evidence) :
    review check_9713ae27cae4_21 e = .conflict ↔ conflictFacts check_9713ae27cae4_21 e :=
  conflict_iff check_9713ae27cae4_21 e
example : tests check_9713ae27cae4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第十三条（节选）　在建（构）筑物外立面安装的窗栏、防护网、遮阳(雨)篷、空调外机等设施，不得有碍市容。
直接禁止行为
-/
def check_756c57fa6d76_13 : Rule := ⟨.direct, "在建（构）筑物外立面安装的窗栏、防护网、遮阳(雨)篷、空调外机等设施，", "", "有碍市容"⟩
theorem rule_756c57fa6d76_13 (e : Evidence) :
    review check_756c57fa6d76_13 e = .conflict ↔ conflictFacts check_756c57fa6d76_13 e :=
  conflict_iff check_756c57fa6d76_13 e
example : tests check_756c57fa6d76_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第十五条（节选）　禁止违反规定在城市道路及两侧、桥梁、地下通道、广场和其他公共场所从事摆摊设点、兜售物品、招工揽活等经营活动。
直接禁止行为
-/
def check_756c57fa6d76_15 : Rule := ⟨.direct, "", "", "违反规定在城市道路及两侧、桥梁、地下通道、广场和其他公共场所从事摆摊设点、兜售物品、招工揽活等经营活动"⟩
theorem rule_756c57fa6d76_15 (e : Evidence) :
    review check_756c57fa6d76_15 e = .conflict ↔ conflictFacts check_756c57fa6d76_15 e :=
  conflict_iff check_756c57fa6d76_15 e
example : tests check_756c57fa6d76_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十条（节选）　禁止占用城市道路及其他公共场地进行车辆维修、装饰或者清洗作业。
直接禁止行为
-/
def check_756c57fa6d76_20 : Rule := ⟨.direct, "", "", "占用城市道路及其他公共场地进行车辆维修、装饰或者清洗作业"⟩
theorem rule_756c57fa6d76_20 (e : Evidence) :
    review check_756c57fa6d76_20 e = .conflict ↔ conflictFacts check_756c57fa6d76_20 e :=
  conflict_iff check_756c57fa6d76_20 e
example : tests check_756c57fa6d76_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第三十条（节选）　饲养犬只及其他宠物不得影响市容环境卫生。
直接禁止行为
-/
def check_756c57fa6d76_30 : Rule := ⟨.direct, "饲养犬只及其他宠物", "", "影响市容环境卫生"⟩
theorem rule_756c57fa6d76_30 (e : Evidence) :
    review check_756c57fa6d76_30 e = .conflict ↔ conflictFacts check_756c57fa6d76_30 e :=
  conflict_iff check_756c57fa6d76_30 e
example : tests check_756c57fa6d76_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第三十一条（节选）　禁止在露天场地、公共场所或者垃圾收集容器内焚烧垃圾、沥青、油毡、皮革、塑料、橡胶、秸秆、枯枝、杂草、落叶以及其他可燃烧产生有毒有害烟尘或者异味的物质。
直接禁止行为
-/
def check_756c57fa6d76_31 : Rule := ⟨.direct, "", "", "在露天场地、公共场所或者垃圾收集容器内焚烧垃圾、沥青、油毡、皮革、塑料、橡胶、秸秆、枯枝、杂草、落叶以及其他可燃烧产生有毒有害烟尘或者异味的物质"⟩
theorem rule_756c57fa6d76_31 (e : Evidence) :
    review check_756c57fa6d76_31 e = .conflict ↔ conflictFacts check_756c57fa6d76_31 e :=
  conflict_iff check_756c57fa6d76_31 e
example : tests check_756c57fa6d76_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第三十三条（节选）　禁止随意倾倒、抛撒或者堆放生活垃圾。
直接禁止行为
-/
def check_756c57fa6d76_33 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒或者堆放生活垃圾"⟩
theorem rule_756c57fa6d76_33 (e : Evidence) :
    review check_756c57fa6d76_33 e = .conflict ↔ conflictFacts check_756c57fa6d76_33 e :=
  conflict_iff check_756c57fa6d76_33 e
example : tests check_756c57fa6d76_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第十三条（节选）　配建的停车设施竣工验收不合格的，主体工程不得交付使用。
直接禁止行为
-/
def check_6354d1eb0403_13 : Rule := ⟨.direct, "配建的停车设施竣工验收不合格的，主体工程", "", "交付使用"⟩
theorem rule_6354d1eb0403_13 (e : Evidence) :
    review check_6354d1eb0403_13 e = .conflict ↔ conflictFacts check_6354d1eb0403_13 e :=
  conflict_iff check_6354d1eb0403_13 e
example : tests check_6354d1eb0403_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
原文节选
第三十二条（节选）　宾馆、饭店、商场、娱乐等场所的经营者和物业服务企业不得擅自占用人行道、公共场地设置公共停车设施。
擅自行为限制
-/
def check_6354d1eb0403_32 : Rule := ⟨.unilateral, "宾馆、饭店、商场、娱乐等场所的经营者和物业服务企业", "擅自", "占用人行道、公共场地设置公共停车设施"⟩
theorem rule_6354d1eb0403_32 (e : Evidence) :
    review check_6354d1eb0403_32 e = .conflict ↔ conflictFacts check_6354d1eb0403_32 e :=
  conflict_iff check_6354d1eb0403_32 e
example : tests check_6354d1eb0403_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡阳市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6d8a8ab00df
原文节选
第十二条（节选）　禁止在公共交通工具、室内公共场所以及托幼机构、学校等未成年人集中活动的场所吸烟。
直接禁止行为
-/
def check_5f325bef89f7_12 : Rule := ⟨.direct, "", "", "在公共交通工具、室内公共场所以及托幼机构、学校等未成年人集中活动的场所吸烟"⟩
theorem rule_5f325bef89f7_12 (e : Evidence) :
    review check_5f325bef89f7_12 e = .conflict ↔ conflictFacts check_5f325bef89f7_12 e :=
  conflict_iff check_5f325bef89f7_12 e
example : tests check_5f325bef89f7_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
