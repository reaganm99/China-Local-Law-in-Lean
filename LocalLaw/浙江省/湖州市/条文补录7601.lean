import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》确立的基本原则，
正向行为及其限定核对
-/
def check_1a654801c6bd_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "遵循", "《中华人民共和国立法法》确立的基本原则"⟩
theorem rule_1a654801c6bd_4 (e : Evidence) :
    review check_1a654801c6bd_4 e = .fulfilled ∨ review check_1a654801c6bd_4 e = .exercised ∨
      review check_1a654801c6bd_4 e = .prohibited ↔ occurred check_1a654801c6bd_4 e :=
  event_iff check_1a654801c6bd_4 e
example : tests check_1a654801c6bd_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第五十二条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_1a654801c6bd_52 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_1a654801c6bd_52 (e : Evidence) :
    review check_1a654801c6bd_52 e = .fulfilled ∨ review check_1a654801c6bd_52 e = .exercised ∨
      review check_1a654801c6bd_52 e = .prohibited ↔ occurred check_1a654801c6bd_52 e :=
  event_iff check_1a654801c6bd_52 e
example : tests check_1a654801c6bd_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十三条（节选）　市、区县人民政府应当推进老年人认知障碍的早期预防和干预工作，
正向行为及其限定核对
-/
def check_0f1d40b64078_23 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "推进", "老年人认知障碍的早期预防和干预工作"⟩
theorem rule_0f1d40b64078_23 (e : Evidence) :
    review check_0f1d40b64078_23 e = .fulfilled ∨ review check_0f1d40b64078_23 e = .exercised ∨
      review check_0f1d40b64078_23 e = .prohibited ↔ occurred check_0f1d40b64078_23 e :=
  event_iff check_0f1d40b64078_23 e
example : tests check_0f1d40b64078_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十七条（节选）　市、县（区）精神文明建设工作机构应当设立不文明行为曝光平台，
正向行为及其限定核对
-/
def check_e82a6e792077_27 : Rule :=
  ⟨"市、县（区）精神文明建设工作机构", .duty, none, "设立", "不文明行为曝光平台"⟩
theorem rule_e82a6e792077_27 (e : Evidence) :
    review check_e82a6e792077_27 e = .fulfilled ∨ review check_e82a6e792077_27 e = .exercised ∨
      review check_e82a6e792077_27 e = .prohibited ↔ occurred check_e82a6e792077_27 e :=
  event_iff check_e82a6e792077_27 e
example : tests check_e82a6e792077_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十八条（节选）　市、区县人民政府应当优化矿产资源开发布局，
正向行为及其限定核对
-/
def check_8e345b48dcf6_28 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "优化", "矿产资源开发布局"⟩
theorem rule_8e345b48dcf6_28 (e : Evidence) :
    review check_8e345b48dcf6_28 e = .fulfilled ∨ review check_8e345b48dcf6_28 e = .exercised ∨
      review check_8e345b48dcf6_28 e = .prohibited ↔ occurred check_8e345b48dcf6_28 e :=
  event_iff check_8e345b48dcf6_28 e
example : tests check_8e345b48dcf6_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十条（节选）　船舶以及有关作业单位、个人，应当遵守污染防治、饮用水水源保护等法律、法规，
正向行为及其限定核对
-/
def check_52f1fd04151d_20 : Rule :=
  ⟨"船舶以及有关作业单位、个人，", .duty, none, "遵守", "污染防治、饮用水水源保护等法律、法规"⟩
theorem rule_52f1fd04151d_20 (e : Evidence) :
    review check_52f1fd04151d_20 e = .fulfilled ∨ review check_52f1fd04151d_20 e = .exercised ∨
      review check_52f1fd04151d_20 e = .prohibited ↔ occurred check_52f1fd04151d_20 e :=
  event_iff check_52f1fd04151d_20 e
example : tests check_52f1fd04151d_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十一条（节选）　市、区县人民政府应当支持绿色金融服务平台建设,推进市、区县贯通联动,加强绿色金融信息共享,深化场景应用,提高绿色投融资效率。
正向行为及其限定核对
-/
def check_27125dec9468_31 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "支持", "绿色金融服务平台建设,推进市、区县贯通联动,加强绿色金融信息共享,深化场景应用,提高绿色投融资效率"⟩
theorem rule_27125dec9468_31 (e : Evidence) :
    review check_27125dec9468_31 e = .fulfilled ∨ review check_27125dec9468_31 e = .exercised ∨
      review check_27125dec9468_31 e = .prohibited ↔ occurred check_27125dec9468_31 e :=
  event_iff check_27125dec9468_31 e
example : tests check_27125dec9468_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《湖州市绿色金融促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29
原文节选
第三十四条（节选）　市、区县人民政府应当支持金融机构按照绿色技术推广目录,在节能环保、清洁能源、清洁生产、生态环境、绿色建筑等方面,完善绿色信贷授信、定价等机制,促进绿色技术创新和应用。
正向行为及其限定核对
-/
def check_27125dec9468_34 : Rule :=
  ⟨"市、区县人民政府", .duty, none, "支持", "金融机构按照绿色技术推广目录,在节能环保、清洁能源、清洁生产、生态环境、绿色建筑等方面,完善绿色信贷授信、定价等机制,促进绿色技术创新和应用"⟩
theorem rule_27125dec9468_34 (e : Evidence) :
    review check_27125dec9468_34 e = .fulfilled ∨ review check_27125dec9468_34 e = .exercised ∨
      review check_27125dec9468_34 e = .prohibited ↔ occurred check_27125dec9468_34 e :=
  event_iff check_27125dec9468_34 e
example : tests check_27125dec9468_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
