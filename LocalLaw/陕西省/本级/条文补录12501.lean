import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十八条（节选）　对具备条件并要求继续生产经营的，由工商行政管理部门责令补办登记手续；不具备条件的，予以取缔。
两处明示条件及对应事项核对
-/
def check_2b3f3302ce0d_38 : Rule :=
  ⟨"对具备条件并要求继续生产经营的", "由工商行政管理部门责令补办登记手续", "不具备条件的", "予以取缔", .independent⟩
theorem rule_2b3f3302ce0d_38 (e : Evidence) :
    ((review check_2b3f3302ce0d_38 e).1 = .refer check_2b3f3302ce0d_38.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b3f3302ce0d_38.first = .yes) ∧
    ((review check_2b3f3302ce0d_38 e).2 = .refer check_2b3f3302ce0d_38.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2b3f3302ce0d_38.second = .yes ∧ additional check_2b3f3302ce0d_38 e = .yes) :=
  review_iff check_2b3f3302ce0d_38 e
set_option maxRecDepth 4096 in
example : tests check_2b3f3302ce0d_38 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第二十四条（节选）　土地使用权转让价格明显低于市场价格的，市、县人民政府有优先购买权；转让土地使用权增值的，转让方应按照规定缴纳土地增值税。
两处明示条件及对应事项核对
-/
def check_550fe6edd2e0_24 : Rule :=
  ⟨"土地使用权转让价格明显低于市场价格的", "市、县人民政府有优先购买权", "转让土地使用权增值的", "转让方应按照规定缴纳土地增值税", .independent⟩
theorem rule_550fe6edd2e0_24 (e : Evidence) :
    ((review check_550fe6edd2e0_24 e).1 = .refer check_550fe6edd2e0_24.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_550fe6edd2e0_24.first = .yes) ∧
    ((review check_550fe6edd2e0_24 e).2 = .refer check_550fe6edd2e0_24.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_550fe6edd2e0_24.second = .yes ∧ additional check_550fe6edd2e0_24 e = .yes) :=
  review_iff check_550fe6edd2e0_24 e
set_option maxRecDepth 4096 in
example : tests check_550fe6edd2e0_24 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第十一条（节选）　职工缴费工资在所在市（地区）职工月平均工资百分之三百以上的，以所在市（地区）职工月平均工资的百分之三百作为缴费工资基数，缴纳基本养老保险费；职工缴费工资在所在市（地区）职工月平均工资百分之六十以下的，以所在市（地区）职工月平均工资的百分之六十作为缴费工资基数，缴纳基本养老保险费。
两处明示条件及对应事项核对
-/
def check_2445d4f8a228_11 : Rule :=
  ⟨"职工缴费工资在所在市（地区）职工月平均工资百分之三百以上的", "以所在市（地区）职工月平均工资的百分之三百作为缴费工资基数，缴纳基本养老保险费", "职工缴费工资在所在市（地区）职工月平均工资百分之六十以下的", "以所在市（地区）职工月平均工资的百分之六十作为缴费工资基数，缴纳基本养老保险费", .independent⟩
theorem rule_2445d4f8a228_11 (e : Evidence) :
    ((review check_2445d4f8a228_11 e).1 = .refer check_2445d4f8a228_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2445d4f8a228_11.first = .yes) ∧
    ((review check_2445d4f8a228_11 e).2 = .refer check_2445d4f8a228_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_2445d4f8a228_11.second = .yes ∧ additional check_2445d4f8a228_11 e = .yes) :=
  review_iff check_2445d4f8a228_11 e
set_option maxRecDepth 4096 in
example : tests check_2445d4f8a228_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2169e94e6295
原文节选
第十条（节选）　予以许可的，颁发无线电频率使用许可证；不予许可的，书面通知申请人并说明理由。
两处明示条件及对应事项核对
-/
def check_7b73e7fdc556_10 : Rule :=
  ⟨"予以许可的", "颁发无线电频率使用许可证", "不予许可的", "书面通知申请人并说明理由", .independent⟩
theorem rule_7b73e7fdc556_10 (e : Evidence) :
    ((review check_7b73e7fdc556_10 e).1 = .refer check_7b73e7fdc556_10.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7b73e7fdc556_10.first = .yes) ∧
    ((review check_7b73e7fdc556_10 e).2 = .refer check_7b73e7fdc556_10.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_7b73e7fdc556_10.second = .yes ∧ additional check_7b73e7fdc556_10 e = .yes) :=
  review_iff check_7b73e7fdc556_10 e
set_option maxRecDepth 4096 in
example : tests check_7b73e7fdc556_10 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第四十三条（节选）　违反本条例规定，擅自发布地方标准的，由省、设区的市标准化行政主管部门责令其及时撤回、消除影响；拒不执行的，由省、设区的市标准化行政主管部门公告废止，对直接负责的主管人员和其他责任人员依法给予处分。
后续条件和初始情形分开核对
-/
def check_68fd06760ad0_43 : Rule :=
  ⟨"违反本条例规定，擅自发布地方标准的", "由省、设区的市标准化行政主管部门责令其及时撤回、消除影响", "拒不执行的", "由省、设区的市标准化行政主管部门公告废止，对直接负责的主管人员和其他责任人员依法给予处分", .later⟩
theorem rule_68fd06760ad0_43 (e : Evidence) :
    ((review check_68fd06760ad0_43 e).1 = .refer check_68fd06760ad0_43.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_68fd06760ad0_43.first = .yes) ∧
    ((review check_68fd06760ad0_43 e).2 = .refer check_68fd06760ad0_43.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_68fd06760ad0_43.second = .yes ∧ additional check_68fd06760ad0_43 e = .yes) :=
  review_iff check_68fd06760ad0_43 e
set_option maxRecDepth 4096 in
example : tests check_68fd06760ad0_43 =
    [true, true, true, true, true, true, true, true, true, false, false, false] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第三十六条（节选）　在渭河流域取水的，由有许可管理权限的水行政主管部门依法许可；属黄河流域管理机构管理权限的，按照国家相关规定执行。
两处明示条件及对应事项核对
-/
def check_872bf1468634_36 : Rule :=
  ⟨"在渭河流域取水的", "由有许可管理权限的水行政主管部门依法许可", "属黄河流域管理机构管理权限的", "按照国家相关规定执行", .independent⟩
theorem rule_872bf1468634_36 (e : Evidence) :
    ((review check_872bf1468634_36 e).1 = .refer check_872bf1468634_36.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_872bf1468634_36.first = .yes) ∧
    ((review check_872bf1468634_36 e).2 = .refer check_872bf1468634_36.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_872bf1468634_36.second = .yes ∧ additional check_872bf1468634_36 e = .yes) :=
  review_iff check_872bf1468634_36 e
set_option maxRecDepth 4096 in
example : tests check_872bf1468634_36 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十一条（节选）　合作、合资勘查矿产资源的，探矿权申请人由书面合同约定；国家出资勘查矿产资源的，受国家委托勘查的单位为探矿权申请人。
两处明示条件及对应事项核对
-/
def check_eca64a133a9b_11 : Rule :=
  ⟨"合作、合资勘查矿产资源的", "探矿权申请人由书面合同约定", "国家出资勘查矿产资源的", "受国家委托勘查的单位为探矿权申请人", .independent⟩
theorem rule_eca64a133a9b_11 (e : Evidence) :
    ((review check_eca64a133a9b_11 e).1 = .refer check_eca64a133a9b_11.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eca64a133a9b_11.first = .yes) ∧
    ((review check_eca64a133a9b_11 e).2 = .refer check_eca64a133a9b_11.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_eca64a133a9b_11.second = .yes ∧ additional check_eca64a133a9b_11 e = .yes) :=
  review_iff check_eca64a133a9b_11 e
set_option maxRecDepth 4096 in
example : tests check_eca64a133a9b_11 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第四十九条（节选）　国家机关和法律法规授权组织未按照本条例规定向信用信息工作机构提供公共信用信息的，由本级社会信用体系建设主管部门书面催促提供；经催促仍不提供的，由有权机关给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分。
两处明示条件及对应事项核对
-/
def check_4f2315f8572f_49 : Rule :=
  ⟨"国家机关和法律法规授权组织未按照本条例规定向信用信息工作机构提供公共信用信息的", "由本级社会信用体系建设主管部门书面催促提供", "经催促仍不提供的", "由有权机关给予通报批评，并对直接负责的主管人员和其他直接责任人员依法给予处分", .independent⟩
theorem rule_4f2315f8572f_49 (e : Evidence) :
    ((review check_4f2315f8572f_49 e).1 = .refer check_4f2315f8572f_49.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4f2315f8572f_49.first = .yes) ∧
    ((review check_4f2315f8572f_49 e).2 = .refer check_4f2315f8572f_49.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_4f2315f8572f_49.second = .yes ∧ additional check_4f2315f8572f_49 e = .yes) :=
  review_iff check_4f2315f8572f_49 e
set_option maxRecDepth 4096 in
example : tests check_4f2315f8572f_49 =
    [true, true, true, true, true, true, true, true, false, false, true, false] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第三十七条（节选）　违反本条例第二十九条规定，收费单位拒不接受财政部门、价格主管部门和审计部门、行政监察部门检查的，对直接负责的主管人员和其他直接责任人员，给予警告、记过或者记大过处分；情节严重的，给予降级或者撤职处分。
程度条件与前段情形分开核对
-/
def check_3a6329e2eed0_37 : Rule :=
  ⟨"违反本条例第二十九条规定，收费单位拒不接受财政部门、价格主管部门和审计部门、行政监察部门检查的", "对直接负责的主管人员和其他直接责任人员，给予警告、记过或者记大过处分", "情节严重的", "给予降级或者撤职处分", .degree⟩
theorem rule_3a6329e2eed0_37 (e : Evidence) :
    ((review check_3a6329e2eed0_37 e).1 = .refer check_3a6329e2eed0_37.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a6329e2eed0_37.first = .yes) ∧
    ((review check_3a6329e2eed0_37 e).2 = .refer check_3a6329e2eed0_37.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_3a6329e2eed0_37.second = .yes ∧ additional check_3a6329e2eed0_37 e = .yes) :=
  review_iff check_3a6329e2eed0_37 e
set_option maxRecDepth 4096 in
example : tests check_3a6329e2eed0_37 =
    [true, true, true, true, true, true, true, true, false, true, false, false] := by rfl

end LocalLaw.Supplement
