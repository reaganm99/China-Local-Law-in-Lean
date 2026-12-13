import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第二条（节选）　自治区人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律规定行使职权。
转引依据与办理记录
-/
def check_f3c0ede61e6b_2 : Rule :=
  ⟨"自治区人民代表大会坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，", "宪法和法律规定", "行使职权", .direct⟩
theorem rule_f3c0ede61e6b_2 (e : Evidence) :
    documented check_f3c0ede61e6b_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3c0ede61e6b_2.matter = .yes ∧
      e.identified check_f3c0ede61e6b_2.basis = .yes ∧ e.fits check_f3c0ede61e6b_2.matter check_f3c0ede61e6b_2.basis = .yes ∧
      condition check_f3c0ede61e6b_2.mode e = true ∧ e.performed check_f3c0ede61e6b_2.basis check_f3c0ede61e6b_2.action = .yes :=
  documented_iff check_f3c0ede61e6b_2 e
example : tests check_f3c0ede61e6b_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第四十三条（节选）　自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
参照依据与可比性记录
-/
def check_f3c0ede61e6b_43 : Rule :=
  ⟨"自治区国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "本章有关规定", "执行", .reference⟩
theorem rule_f3c0ede61e6b_43 (e : Evidence) :
    documented check_f3c0ede61e6b_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3c0ede61e6b_43.matter = .yes ∧
      e.identified check_f3c0ede61e6b_43.basis = .yes ∧ e.fits check_f3c0ede61e6b_43.matter check_f3c0ede61e6b_43.basis = .yes ∧
      condition check_f3c0ede61e6b_43.mode e = true ∧ e.performed check_f3c0ede61e6b_43.basis check_f3c0ede61e6b_43.action = .yes :=
  documented_iff check_f3c0ede61e6b_43 e
example : tests check_f3c0ede61e6b_43 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第三十四条（节选）　区域性、行业性工资集体协商的程序、内容，参照企业工资集体协商的规定执行。
参照依据与可比性记录
-/
def check_4a1dbb6d9782_34 : Rule :=
  ⟨"区域性、行业性工资集体协商的程序、内容，", "企业工资集体协商的规定", "执行", .reference⟩
theorem rule_4a1dbb6d9782_34 (e : Evidence) :
    documented check_4a1dbb6d9782_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_4a1dbb6d9782_34.matter = .yes ∧
      e.identified check_4a1dbb6d9782_34.basis = .yes ∧ e.fits check_4a1dbb6d9782_34.matter check_4a1dbb6d9782_34.basis = .yes ∧
      condition check_4a1dbb6d9782_34.mode e = true ∧ e.performed check_4a1dbb6d9782_34.basis check_4a1dbb6d9782_34.action = .yes :=
  documented_iff check_4a1dbb6d9782_34 e
example : tests check_4a1dbb6d9782_34 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第八条（节选）　司法鉴定协会在司法行政部门的指导、监督下，依照协会章程开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒，依法维护会员合法权益。
转引依据与办理记录
-/
def check_0db48b5bed72_8 : Rule :=
  ⟨"司法鉴定协会在司法行政部门的指导、监督下，", "协会章程", "开展职业道德、执业纪律和行业规范等教育培训和管理，受理投诉和会员申诉，调解执业纠纷，实施行业惩戒，依法维护会员合法权益", .direct⟩
theorem rule_0db48b5bed72_8 (e : Evidence) :
    documented check_0db48b5bed72_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_0db48b5bed72_8.matter = .yes ∧
      e.identified check_0db48b5bed72_8.basis = .yes ∧ e.fits check_0db48b5bed72_8.matter check_0db48b5bed72_8.basis = .yes ∧
      condition check_0db48b5bed72_8.mode e = true ∧ e.performed check_0db48b5bed72_8.basis check_0db48b5bed72_8.action = .yes :=
  documented_iff check_0db48b5bed72_8 e
example : tests check_0db48b5bed72_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第六十条（节选）　从事本条例第十条第一款规定以外的鉴定活动的机构和人员，由相关行政管理部门按照有关法律、法规进行管理。
转引依据与办理记录
-/
def check_0db48b5bed72_60 : Rule :=
  ⟨"从事本条例第十条第一款规定以外的鉴定活动的机构和人员，由相关行政管理部门", "有关法律、法规", "进行管理", .direct⟩
theorem rule_0db48b5bed72_60 (e : Evidence) :
    documented check_0db48b5bed72_60 e = true ↔ e.sameVersion = true ∧ e.inScope check_0db48b5bed72_60.matter = .yes ∧
      e.identified check_0db48b5bed72_60.basis = .yes ∧ e.fits check_0db48b5bed72_60.matter check_0db48b5bed72_60.basis = .yes ∧
      condition check_0db48b5bed72_60.mode e = true ∧ e.performed check_0db48b5bed72_60.basis check_0db48b5bed72_60.action = .yes :=
  documented_iff check_0db48b5bed72_60 e
example : tests check_0db48b5bed72_60 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第十七条（节选）　旗县级以上人民代表大会常务委员会按照有备必审的要求完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查。
转引依据与办理记录
-/
def check_db7642a8880c_17 : Rule :=
  ⟨"旗县级以上人民代表大会常务委员会", "有备必审的要求", "完善审查工作机制，细化审查内容，规范审查程序，综合运用主动审查、依申请审查、移送审查、专项审查和联合审查等方式，依法对规范性文件开展审查", .direct⟩
theorem rule_db7642a8880c_17 (e : Evidence) :
    documented check_db7642a8880c_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_db7642a8880c_17.matter = .yes ∧
      e.identified check_db7642a8880c_17.basis = .yes ∧ e.fits check_db7642a8880c_17.matter check_db7642a8880c_17.basis = .yes ∧
      condition check_db7642a8880c_17.mode e = true ∧ e.performed check_db7642a8880c_17.basis check_db7642a8880c_17.action = .yes :=
  documented_iff check_db7642a8880c_17 e
example : tests check_db7642a8880c_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十八条（节选）　有关行业协会商会依照法律、法规和章程，发挥协调和自律作用，及时反映行业诉求，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等方面的服务。
转引依据与办理记录
-/
def check_0905180b55ea_28 : Rule :=
  ⟨"有关行业协会商会", "法律、法规和章程", "发挥协调和自律作用，及时反映行业诉求，为民营经济组织及其经营者提供信息咨询、宣传培训、市场拓展、权益保护、纠纷处理等方面的服务", .direct⟩
theorem rule_0905180b55ea_28 (e : Evidence) :
    documented check_0905180b55ea_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_0905180b55ea_28.matter = .yes ∧
      e.identified check_0905180b55ea_28.basis = .yes ∧ e.fits check_0905180b55ea_28.matter check_0905180b55ea_28.basis = .yes ∧
      condition check_0905180b55ea_28.mode e = true ∧ e.performed check_0905180b55ea_28.basis check_0905180b55ea_28.action = .yes :=
  documented_iff check_0905180b55ea_28 e
example : tests check_0905180b55ea_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第三十二条（节选）　违反本条例第二十一条第一项规定的，非法侵占电力设施建设依法征收的土地，按照国家有关规定处理。
转引依据与办理记录
-/
def check_cf1ce8b61574_32 : Rule :=
  ⟨"违反本条例第二十一条第一项规定的，非法侵占电力设施建设依法征收的土地，", "国家有关规定", "处理", .direct⟩
theorem rule_cf1ce8b61574_32 (e : Evidence) :
    documented check_cf1ce8b61574_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_cf1ce8b61574_32.matter = .yes ∧
      e.identified check_cf1ce8b61574_32.basis = .yes ∧ e.fits check_cf1ce8b61574_32.matter check_cf1ce8b61574_32.basis = .yes ∧
      condition check_cf1ce8b61574_32.mode e = true ∧ e.performed check_cf1ce8b61574_32.basis check_cf1ce8b61574_32.action = .yes :=
  documented_iff check_cf1ce8b61574_32 e
example : tests check_cf1ce8b61574_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第四十六条（节选）　符合强制性国家标准的电动摩托车、电动轻便摩托车、普通三轮摩托车按照机动车相关法律、法规进行管理。
转引依据与办理记录
-/
def check_9139632c2e46_46 : Rule :=
  ⟨"符合强制性国家标准的电动摩托车、电动轻便摩托车、普通三轮摩托车", "机动车相关法律、法规", "进行管理", .direct⟩
theorem rule_9139632c2e46_46 (e : Evidence) :
    documented check_9139632c2e46_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_9139632c2e46_46.matter = .yes ∧
      e.identified check_9139632c2e46_46.basis = .yes ∧ e.fits check_9139632c2e46_46.matter check_9139632c2e46_46.basis = .yes ∧
      condition check_9139632c2e46_46.mode e = true ∧ e.performed check_9139632c2e46_46.basis check_9139632c2e46_46.action = .yes :=
  documented_iff check_9139632c2e46_46 e
example : tests check_9139632c2e46_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《内蒙古自治区额济纳胡杨林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
原文节选
第二条（节选）　内蒙古额济纳胡杨林国家级自然保护区范围内胡杨林的保护和管理依照国家有关自然保护区法律法规执行。
转引依据与办理记录
-/
def check_8a02c131fe2b_2 : Rule :=
  ⟨"内蒙古额济纳胡杨林国家级自然保护区范围内胡杨林的保护和管理", "国家有关自然保护区法律法规", "执行", .direct⟩
theorem rule_8a02c131fe2b_2 (e : Evidence) :
    documented check_8a02c131fe2b_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_8a02c131fe2b_2.matter = .yes ∧
      e.identified check_8a02c131fe2b_2.basis = .yes ∧ e.fits check_8a02c131fe2b_2.matter check_8a02c131fe2b_2.basis = .yes ∧
      condition check_8a02c131fe2b_2.mode e = true ∧ e.performed check_8a02c131fe2b_2.basis check_8a02c131fe2b_2.action = .yes :=
  documented_iff check_8a02c131fe2b_2 e
example : tests check_8a02c131fe2b_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
