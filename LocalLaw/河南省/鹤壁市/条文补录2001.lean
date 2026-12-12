import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《鹤壁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444
原文节选
第十条（节选）　各级人民政府应当加强下列农村人居环境治理基础设施建设：（一）生活饮用水、供电、通信、排水、照明设施；（二）公共厕所和生活垃圾、建筑垃圾、生活污水、黑臭水体处理设施；（三）道路、桥涵、绿地、绿化设施；（四）秸秆、农用薄膜、农业投入品包装废弃物、畜禽粪污处理设施；（五）文化、体育、娱乐、防灾设施；（六）其他与农村人居环境治理有关的基础设施。
清单义务适用
-/
def check_7695cffe7983_10 : Rule := ⟨.duty, "各级人民政府应当加强下列农村人居环境治理基础设施建设：", ["生活饮用水、供电、通信、排水、照明设施", "公共厕所和生活垃圾、建筑垃圾、生活污水、黑臭水体处理设施", "道路、桥涵、绿地、绿化设施", "秸秆、农用薄膜、农业投入品包装废弃物、畜禽粪污处理设施", "文化、体育、娱乐、防灾设施", "其他与农村人居环境治理有关的基础设施"]⟩
theorem rule_7695cffe7983_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_7695cffe7983_10.items[k]? = some s) (a : eligible e s) :
    review check_7695cffe7983_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7695cffe7983_10 e k s h a
example : tests check_7695cffe7983_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《鹤壁市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589
原文节选
第十九条（节选）　生活垃圾处理企业应当遵守下列规定：（一）配置相应处理设施，并保证设施正常运行；（二）处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准；（三）按照规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据。
清单义务适用
-/
def check_2c08dbbbb647_19 : Rule := ⟨.duty, "生活垃圾处理企业应当遵守下列规定：", ["配置相应处理设施，并保证设施正常运行", "处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准", "按照规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据"]⟩
theorem rule_2c08dbbbb647_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_2c08dbbbb647_19.items[k]? = some s) (a : eligible e s) :
    review check_2c08dbbbb647_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_2c08dbbbb647_19 e k s h a
example : tests check_2c08dbbbb647_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
