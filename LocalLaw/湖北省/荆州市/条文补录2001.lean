import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第十五条（节选）　重点管理区内个人申请养犬登记，应当符合下列条件：（一）具有完全民事行为能力；（二）有固定住所且独户居住；（三）犬只品种、数量符合规定；（四）犬只已按规定实施免疫；（五）法律、法规规定的其他条件。
清单义务适用
-/
def check_7050ce6b1e91_15 : Rule := ⟨.duty, "重点管理区内个人申请养犬登记，应当符合下列条件：", ["具有完全民事行为能力", "有固定住所且独户居住", "犬只品种、数量符合规定", "犬只已按规定实施免疫", "法律、法规规定的其他条件"]⟩
theorem rule_7050ce6b1e91_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_7050ce6b1e91_15.items[k]? = some s) (a : eligible e s) :
    review check_7050ce6b1e91_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7050ce6b1e91_15 e k s h a
example : tests check_7050ce6b1e91_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十三条（节选）　建筑工程施工除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：（一）建筑施工脚手架外侧设置符合标准的密目防尘安全网，网间连接严密；（二）对建筑垃圾进行清理时，采取洒水、喷淋等防尘措施，清理出的建筑垃圾密闭清运，不得高空抛撒。
清单义务适用
-/
def check_7c25b2964ba1_13 : Rule := ⟨.duty, "建筑工程施工除符合本条例第十二条规定外，还应当符合下列扬尘污染防治要求：", ["建筑施工脚手架外侧设置符合标准的密目防尘安全网，网间连接严密", "对建筑垃圾进行清理时，采取洒水、喷淋等防尘措施，清理出的建筑垃圾密闭清运，不得高空抛撒"]⟩
theorem rule_7c25b2964ba1_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c25b2964ba1_13.items[k]? = some s) (a : eligible e s) :
    review check_7c25b2964ba1_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c25b2964ba1_13 e k s h a
example : tests check_7c25b2964ba1_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十六条（节选）　堆放工业物料、建筑物料、建筑垃圾等易产生扬尘污染物料的堆场，应当符合下列扬尘污染防治要求：（一）采用密闭仓储设施或者设置不低于堆放高度的严密围挡，并配备喷淋或者其他防尘设施；（二）频繁装卸作业的，在密闭车间进行，露天装卸作业的，采取洒水等防尘措施；（三）采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施；（四）裸露的场地和集中堆放的物料采取充分覆盖、固化、洒水或者绿化等防尘措施。
清单义务适用
-/
def check_7c25b2964ba1_16 : Rule := ⟨.duty, "堆放工业物料、建筑物料、建筑垃圾等易产生扬尘污染物料的堆场，应当符合下列扬尘污染防治要求：", ["采用密闭仓储设施或者设置不低于堆放高度的严密围挡，并配备喷淋或者其他防尘设施", "频繁装卸作业的，在密闭车间进行，露天装卸作业的，采取洒水等防尘措施", "采用密闭输送设备作业的，在装料、卸料处配备吸尘、喷淋等防尘设施", "裸露的场地和集中堆放的物料采取充分覆盖、固化、洒水或者绿化等防尘措施"]⟩
theorem rule_7c25b2964ba1_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c25b2964ba1_16.items[k]? = some s) (a : eligible e s) :
    review check_7c25b2964ba1_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c25b2964ba1_16 e k s h a
example : tests check_7c25b2964ba1_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当符合下列扬尘污染防治要求：（一）运输车辆采取密闭或者其他有效措施防止物料遗撒；（二）运输车辆安装定位装置，按照规定的路线和时间行驶；（三）在规定的场所倾倒物料，装卸物料应当采取密闭或者喷淋等方式防治扬尘污染。
清单义务适用
-/
def check_7c25b2964ba1_17 : Rule := ⟨.duty, "运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料，应当符合下列扬尘污染防治要求：", ["运输车辆采取密闭或者其他有效措施防止物料遗撒", "运输车辆安装定位装置，按照规定的路线和时间行驶", "在规定的场所倾倒物料，装卸物料应当采取密闭或者喷淋等方式防治扬尘污染"]⟩
theorem rule_7c25b2964ba1_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c25b2964ba1_17.items[k]? = some s) (a : eligible e s) :
    review check_7c25b2964ba1_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c25b2964ba1_17 e k s h a
example : tests check_7c25b2964ba1_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《荆州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c
原文节选
第十八条（节选）　实施城市绿化施工等活动除符合本条例第十二条相关规定外，还应当符合下列扬尘污染防治要求：（一）绿化作业土壤在四十八小时内未使用或者清运的，采取充分覆盖、洒水等防尘措施；（二）道路中心隔离带、分车带以及路边实施绿化时，回填土边缘低于路缘石；（三）绿化带、行道树下的裸露土地充分覆盖或者绿化。
清单义务适用
-/
def check_7c25b2964ba1_18 : Rule := ⟨.duty, "实施城市绿化施工等活动除符合本条例第十二条相关规定外，还应当符合下列扬尘污染防治要求：", ["绿化作业土壤在四十八小时内未使用或者清运的，采取充分覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边实施绿化时，回填土边缘低于路缘石", "绿化带、行道树下的裸露土地充分覆盖或者绿化"]⟩
theorem rule_7c25b2964ba1_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_7c25b2964ba1_18.items[k]? = some s) (a : eligible e s) :
    review check_7c25b2964ba1_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7c25b2964ba1_18 e k s h a
example : tests check_7c25b2964ba1_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
